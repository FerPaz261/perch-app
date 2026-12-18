/// Mirror of the generated CategoryKind enums; adapters map by name.
enum SeedKind { income, expense }

class CategorySeed {
  const CategorySeed(this.name, this.iconId, this.kind);

  final String name;

  /// Key into the Flutter app's icon map.
  final String iconId;
  final SeedKind kind;
}

/// Starter categories created on first-run bootstrap in English.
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

/// Starter categories created on first-run bootstrap in Spanish.
const spanishCategorySeeds = [
  CategorySeed('Supermercado', 'groceries', SeedKind.expense),
  CategorySeed('Comer fuera', 'restaurant', SeedKind.expense),
  CategorySeed('Transporte', 'transport', SeedKind.expense),
  CategorySeed('Hogar y alquiler', 'home', SeedKind.expense),
  CategorySeed('Servicios', 'utilities', SeedKind.expense),
  CategorySeed('Salud', 'health', SeedKind.expense),
  CategorySeed('Entretenimiento', 'entertainment', SeedKind.expense),
  CategorySeed('Compras', 'shopping', SeedKind.expense),
  CategorySeed('Educación', 'education', SeedKind.expense),
  CategorySeed('Familia y regalos', 'gifts', SeedKind.expense),
  CategorySeed('Otros', 'other', SeedKind.expense),
  CategorySeed('Salario', 'salary', SeedKind.income),
  CategorySeed('Freelance', 'freelance', SeedKind.income),
  CategorySeed('Regalos', 'gifts', SeedKind.income),
  CategorySeed('Otros ingresos', 'other', SeedKind.income),
];

/// Returns starter categories matched to [languageCode] (e.g. `'es'` or
/// `'es-HN'`), falling back to [defaultCategorySeeds] for any other locale.
List<CategorySeed> defaultCategorySeedsFor(String? languageCode) {
  final primary = languageCode
      ?.trim()
      .toLowerCase()
      .split(RegExp('[-_]'))
      .first;
  return primary == 'es' ? spanishCategorySeeds : defaultCategorySeeds;
}

/// Default USD<->HNL seed rate used at bootstrap; editable in Settings.
const defaultUsdToHnlRate = 26.0;
