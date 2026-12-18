import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;
import 'package:perch_logic/perch_logic.dart' as logic;
import 'package:serverpod_database/serverpod_database.dart'
    show ColumnOrderingOperations;

import '../../../core/errors/failures.dart';
import '../../../core/local/local_store.dart';
import '../domain/project_repository.dart';

/// Local SQLite implementation of [ProjectRepository]. Every write journals
/// into the sync outbox in the same transaction.
class LocalProjectRepositoryImpl implements ProjectRepository {
  const LocalProjectRepositoryImpl(this._store);

  final LocalStore _store;

  @override
  Future<List<ProjectWithProgress>> list({
    required bool includeArchived,
  }) async {
    try {
      final projects = await Project.db.find(
        _store.session,
        where: (t) {
          var expr = t.deletedAt.equals(null);
          if (!includeArchived) expr = expr & t.archived.equals(false);
          return expr;
        },
        orderBy: (t) => t.createdAt.desc(),
      );
      if (projects.isEmpty) return [];

      final contributions = await ProjectContribution.db.find(
        _store.session,
        where: (t) => t.deletedAt.equals(null),
      );
      final savedByProject = <UuidValue, int>{};
      for (final c in contributions) {
        savedByProject[c.projectId] =
            (savedByProject[c.projectId] ?? 0) + c.amountMinor;
      }
      return [
        for (final project in projects)
          ProjectWithProgress(
            project: project,
            savedMinor: savedByProject[project.id] ?? 0,
          ),
      ];
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<Project> createProject({
    required String name,
    required int targetAmountMinor,
    DateTime? targetDate,
    required String iconId,
    String? note,
  }) async {
    try {
      return await Project.db.insertRow(
        _store.session,
        Project(
          name: _validName(name),
          targetAmountMinor: _validTarget(targetAmountMinor),
          targetDate: targetDate,
          iconId: iconId,
          note: _clean(note),
          archived: false,
        ),
      );
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<Project> updateProject({
    required UuidValue id,
    required String name,
    required int targetAmountMinor,
    DateTime? targetDate,
    required String iconId,
    String? note,
    required bool archived,
  }) async {
    try {
      final project = await _ownedProject(id);
      return await _store.session.db.transaction((transaction) async {
        final updated = await Project.db.updateRow(
          _store.session,
          project.copyWith(
            name: _validName(name),
            targetAmountMinor: _validTarget(targetAmountMinor),
            targetDate: targetDate,
            iconId: iconId,
            note: _clean(note),
            archived: archived,
            updatedAt: DateTime.now().toUtc(),
          ),
          transaction: transaction,
        );
        await _store.journal(
          transaction,
          Project.t.tableName,
          updated.id!,
        );
        return updated;
      });
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<void> deleteProject(UuidValue id) async {
    try {
      final project = await _ownedProject(id);
      final now = DateTime.now().toUtc();
      await _store.session.db.transaction((transaction) async {
        final contributions = await ProjectContribution.db.find(
          _store.session,
          where: (t) => t.projectId.equals(id) & t.deletedAt.equals(null),
          transaction: transaction,
        );
        if (contributions.isNotEmpty) {
          await ProjectContribution.db.update(
            _store.session,
            [
              for (final c in contributions)
                c.copyWith(deletedAt: now, updatedAt: now),
            ],
            transaction: transaction,
          );
          for (final c in contributions) {
            await _store.journal(
              transaction,
              ProjectContribution.t.tableName,
              c.id!,
            );
          }
        }
        await Project.db.updateRow(
          _store.session,
          project.copyWith(deletedAt: now, updatedAt: now),
          transaction: transaction,
        );
        await _store.journal(
          transaction,
          Project.t.tableName,
          project.id!,
        );
      });
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<List<ProjectContribution>> contributions(UuidValue projectId) async {
    try {
      await _ownedProject(projectId);
      return await ProjectContribution.db.find(
        _store.session,
        where: (t) => t.projectId.equals(projectId) & t.deletedAt.equals(null),
        orderByList: (t) => [t.date.desc(), t.createdAt.desc()],
      );
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<ProjectContribution> addContribution({
    required UuidValue projectId,
    required int amountMinor,
    required DateTime date,
    String? note,
  }) async {
    try {
      if (amountMinor <= 0) {
        throw PerchException(
          message: 'Amount must be greater than zero.',
          code: logic.PerchErrorCode.amountMustBePositive.name,
        );
      }
      await _ownedProject(projectId);
      return await _store.session.db.transaction((transaction) async {
        final inserted = await ProjectContribution.db.insertRow(
          _store.session,
          ProjectContribution(
            projectId: projectId,
            amountMinor: amountMinor,
            date: date,
            note: _clean(note),
          ),
          transaction: transaction,
        );
        await _store.journal(
          transaction,
          ProjectContribution.t.tableName,
          inserted.id!,
        );
        return inserted;
      });
    } catch (e) {
      throw failureFrom(e);
    }
  }

  @override
  Future<void> deleteContribution(UuidValue id) async {
    try {
      final contribution = await ProjectContribution.db.findFirstRow(
        _store.session,
        where: (t) => t.id.equals(id) & t.deletedAt.equals(null),
      );
      if (contribution == null) {
        throw PerchException(
          message: 'Contribution not found.',
          code: logic.PerchErrorCode.contributionNotFound.name,
        );
      }
      final now = DateTime.now().toUtc();
      await _store.session.db.transaction((transaction) async {
        await ProjectContribution.db.updateRow(
          _store.session,
          contribution.copyWith(deletedAt: now, updatedAt: now),
          transaction: transaction,
        );
        await _store.journal(
          transaction,
          ProjectContribution.t.tableName,
          contribution.id!,
        );
      });
    } catch (e) {
      throw failureFrom(e);
    }
  }

  String _validName(String name) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw PerchException(
        message: 'Give the plan a name.',
        code: logic.PerchErrorCode.planNameRequired.name,
      );
    }
    return trimmed;
  }

  int _validTarget(int targetAmountMinor) {
    if (targetAmountMinor <= 0) {
      throw PerchException(
        message: 'Set a target above zero.',
        code: logic.PerchErrorCode.planTargetMustBePositive.name,
      );
    }
    return targetAmountMinor;
  }

  String? _clean(String? note) {
    final trimmed = note?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }

  Future<Project> _ownedProject(UuidValue id) async {
    final project = await Project.db.findFirstRow(
      _store.session,
      where: (t) => t.id.equals(id) & t.deletedAt.equals(null),
    );
    if (project == null) {
      throw PerchException(
        message: 'Plan not found.',
        code: logic.PerchErrorCode.planNotFound.name,
      );
    }
    return project;
  }
}
