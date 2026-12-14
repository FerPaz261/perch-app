/// Shared category validation rules and user-facing error messages.
abstract final class CategoryMessages {
  static const nameRequired = 'Give the category a name.';
  static const notFound = 'Category not found.';
  static const inUse =
      'This category has entries or recurring rules. Archive or merge it '
      'instead.';
  static const mergeIntoSelf = 'Pick a different category to merge into.';
  static const mergeAcrossKinds =
      'Categories merge only with others of the same kind.';

  static String duplicate(String name) =>
      'You already have a category called $name.';
}

/// [name] trimmed, or null when nothing is left.
String? cleanCategoryName(String name) {
  final trimmed = name.trim();
  return trimmed.isEmpty ? null : trimmed;
}

/// Whether [name] matches any of [existingNames], ignoring case and
/// surrounding whitespace. Callers pass the live (archived included)
/// names of the same kind, minus the category being edited.
bool isDuplicateCategoryName(String name, Iterable<String> existingNames) {
  final key = name.trim().toLowerCase();
  return existingNames.any((other) => other.trim().toLowerCase() == key);
}
