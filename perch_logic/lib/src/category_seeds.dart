/// Mirror of the generated CategoryKind enums; adapters map by name.
enum SeedKind { income, expense }

class CategorySeed {
  const CategorySeed(this.name, this.iconId, this.kind);

  final String name;

  /// Key into the Flutter app's icon map.
  final String iconId;
  final SeedKind kind;
}

/// Starter categories created on first-run bootstrap — the same list whether
/// onboarding runs against the server or the guest-mode local store.
const defaultCategorySeeds = [
  CategorySeed('Groceries', 'groceries', SeedKind.expense),
  CategorySeed('Eating Out', 'restaurant', SeedKind.expense),
  CategorySeed('Transport', 'transport', SeedKind.expense),
  CategorySeed('Home & Rent', 'home', SeedKind.expense),
  CategorySeed('Utilities', 'utilities', SeedKind.expense),
  CategorySeed('Health', 'health', SeedKind.expense),
  CategorySeed('Entertainment', 'entertainment', SeedKind.expense),
  CategorySeed('Shopping', 'shopping', SeedKind.expense),
  CategorySeed('Education', 'education', SeedKind.expense),
  CategorySeed('Family & Gifts', 'gifts', SeedKind.expense),
  CategorySeed('Other', 'other', SeedKind.expense),
  CategorySeed('Salary', 'salary', SeedKind.income),
  CategorySeed('Freelance', 'freelance', SeedKind.income),
  CategorySeed('Gifts', 'gifts', SeedKind.income),
  CategorySeed('Other Income', 'other', SeedKind.income),
];

/// Default USD<->HNL seed rate used at bootstrap; editable in Settings.
const defaultUsdToHnlRate = 26.0;
