import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

/// Contract for managing user categories. Kind is fixed at creation; a
/// category still referenced by entries or recurring rules is archived or
/// merged rather than deleted.
abstract interface class CategoryRepository {
  /// Categories ordered by the user's manual sort order.
  Future<List<Category>> list({required bool includeArchived});

  /// Rejects an empty name and a case-insensitive duplicate within [kind].
  Future<Category> createCategory({
    required String name,
    required String iconId,
    required CategoryKind kind,
  });

  /// Renames, re-icons and archives/unarchives. Archiving ends the
  /// category's budget.
  Future<Category> updateCategory({
    required UuidValue id,
    required String name,
    required String iconId,
    required bool archived,
  });

  /// [orderedIds] is the full desired order; only rows whose position
  /// changes are written.
  Future<void> reorder(List<UuidValue> orderedIds);

  /// What still points at the category.
  Future<CategoryUsage> usage(UuidValue id);

  /// Deletes an unused category (and its budget). Refused while entries
  /// or recurring rules use it.
  Future<void> deleteCategory(UuidValue id);

  /// Moves [sourceId]'s entries, rules and budget into [targetId] (same
  /// kind), then deletes the source. Returns the target.
  Future<Category> mergeCategory({
    required UuidValue sourceId,
    required UuidValue targetId,
  });
}
