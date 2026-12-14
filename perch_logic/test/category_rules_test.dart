import 'package:perch_logic/perch_logic.dart';
import 'package:test/test.dart';

void main() {
  group('cleanCategoryName', () {
    test('trims surrounding whitespace', () {
      expect(cleanCategoryName('  Coffee '), 'Coffee');
    });

    test('returns null for blank names', () {
      expect(cleanCategoryName('   '), isNull);
      expect(cleanCategoryName(''), isNull);
    });
  });

  group('isDuplicateCategoryName', () {
    test('matches ignoring case and whitespace', () {
      expect(isDuplicateCategoryName('coffee', [' Coffee', 'Rent']), isTrue);
    });

    test('does not match different names', () {
      expect(isDuplicateCategoryName('Coffee', ['Cafe', 'Rent']), isFalse);
    });

    test('empty list never matches', () {
      expect(isDuplicateCategoryName('Coffee', const []), isFalse);
    });
  });

  test('duplicate message names the category', () {
    expect(
      CategoryMessages.duplicate('Coffee'),
      'You already have a category called Coffee.',
    );
  });
}
