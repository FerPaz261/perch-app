import 'package:perch_logic/perch_logic.dart';
import 'package:test/test.dart';

void main() {
  group('defaultCategorySeedsFor', () {
    test('returns English seeds by default and for unknown locales', () {
      expect(defaultCategorySeedsFor(null), same(defaultCategorySeeds));
      expect(defaultCategorySeedsFor('en'), same(defaultCategorySeeds));
      expect(defaultCategorySeedsFor('en-US'), same(defaultCategorySeeds));
      expect(defaultCategorySeedsFor('fr'), same(defaultCategorySeeds));
    });

    test('returns Spanish seeds for es and regional es tags', () {
      expect(defaultCategorySeedsFor('es'), same(spanishCategorySeeds));
      expect(defaultCategorySeedsFor('es-HN'), same(spanishCategorySeeds));
      expect(defaultCategorySeedsFor('es_419'), same(spanishCategorySeeds));
      expect(defaultCategorySeedsFor(' ES '), same(spanishCategorySeeds));
    });

    test('Spanish seeds match English seed structure 1:1', () {
      expect(spanishCategorySeeds.length, defaultCategorySeeds.length);
      for (var i = 0; i < defaultCategorySeeds.length; i++) {
        final en = defaultCategorySeeds[i];
        final es = spanishCategorySeeds[i];
        expect(es.iconId, en.iconId);
        expect(es.kind, en.kind);
        expect(es.name.trim(), isNotEmpty);
      }
    });
  });

  group('PerchErrorCode', () {
    test('round-trips every code name through tryParse', () {
      for (final code in PerchErrorCode.values) {
        expect(PerchErrorCode.tryParse(code.name), code);
      }
      expect(PerchErrorCode.tryParse(null), isNull);
      expect(PerchErrorCode.tryParse('unknown_code'), isNull);
    });
  });
}
