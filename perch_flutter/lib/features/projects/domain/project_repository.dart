import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

/// Contract for savings plans and their contributions (base currency).
abstract interface class ProjectRepository {
  Future<List<ProjectWithProgress>> list({required bool includeArchived});

  Future<Project> createProject({
    required String name,
    required int targetAmountMinor,
    DateTime? targetDate,
    required String iconId,
    String? note,
  });

  Future<Project> updateProject({
    required UuidValue id,
    required String name,
    required int targetAmountMinor,
    DateTime? targetDate,
    required String iconId,
    String? note,
    required bool archived,
  });

  /// Soft-deletes the plan and its contributions together.
  Future<void> deleteProject(UuidValue id);

  Future<List<ProjectContribution>> contributions(UuidValue projectId);

  Future<ProjectContribution> addContribution({
    required UuidValue projectId,
    required int amountMinor,
    required DateTime date,
    String? note,
  });

  Future<void> deleteContribution(UuidValue id);
}
