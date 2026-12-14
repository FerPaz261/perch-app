import 'package:perch_logic/perch_logic.dart';
import 'package:test/test.dart';

class BudgetStatusMock {
  BudgetStatusMock({required this.id, required this.spent, this.budget});

  final String id;
  final int spent;
  final int? budget;
}

void main() {
  group('sortBudgetStatuses', () {
    test('budgeted entries come before unbudgeted', () {
      final statuses = [
        BudgetStatusMock(id: 'unbudgeted', spent: 5000, budget: null),
        BudgetStatusMock(id: 'budgeted', spent: 3000, budget: 10000),
      ];
      sortBudgetStatuses(
        statuses,
        budgetOf: (s) => s.budget,
        spentOf: (s) => s.spent,
      );
      expect(statuses[0].id, 'budgeted');
      expect(statuses[1].id, 'unbudgeted');
    });

    test('among budgeted, higher spent/budget ratio comes first', () {
      final statuses = [
        BudgetStatusMock(id: 'low-pressure', spent: 2000, budget: 10000), // 0.2
        BudgetStatusMock(
          id: 'high-pressure',
          spent: 8000,
          budget: 10000,
        ), // 0.8
      ];
      sortBudgetStatuses(
        statuses,
        budgetOf: (s) => s.budget,
        spentOf: (s) => s.spent,
      );
      expect(statuses[0].id, 'high-pressure');
      expect(statuses[1].id, 'low-pressure');
    });

    test('among unbudgeted, higher spent comes first', () {
      final statuses = [
        BudgetStatusMock(id: 'low-spend', spent: 2000, budget: null),
        BudgetStatusMock(id: 'high-spend', spent: 8000, budget: null),
      ];
      sortBudgetStatuses(
        statuses,
        budgetOf: (s) => s.budget,
        spentOf: (s) => s.spent,
      );
      expect(statuses[0].id, 'high-spend');
      expect(statuses[1].id, 'low-spend');
    });

    test('zero budget is treated as 1 (no division by zero)', () {
      final statuses = [
        BudgetStatusMock(id: 'full-spend', spent: 5000, budget: 0),
        BudgetStatusMock(id: 'half-spend', spent: 3000, budget: 0),
      ];
      sortBudgetStatuses(
        statuses,
        budgetOf: (s) => s.budget,
        spentOf: (s) => s.spent,
      );
      // Both have budget=0, so divided by 1; higher spent first
      expect(statuses[0].id, 'full-spend');
      expect(statuses[1].id, 'half-spend');
    });

    test('mixed budgeted and unbudgeted: budgeted first, then by ratio', () {
      final statuses = [
        BudgetStatusMock(id: 'unbudgeted', spent: 9000, budget: null),
        BudgetStatusMock(id: 'low-ratio', spent: 2000, budget: 10000), // 0.2
        BudgetStatusMock(id: 'high-ratio', spent: 9000, budget: 10000), // 0.9
      ];
      sortBudgetStatuses(
        statuses,
        budgetOf: (s) => s.budget,
        spentOf: (s) => s.spent,
      );
      expect(statuses[0].id, 'high-ratio');
      expect(statuses[1].id, 'low-ratio');
      expect(statuses[2].id, 'unbudgeted');
    });

    test('empty list sorts without error', () {
      final statuses = <BudgetStatusMock>[];
      sortBudgetStatuses(
        statuses,
        budgetOf: (s) => s.budget,
        spentOf: (s) => s.spent,
      );
      expect(statuses, isEmpty);
    });

    test('single item list is unchanged', () {
      final statuses = [
        BudgetStatusMock(id: 'only', spent: 5000, budget: 10000),
      ];
      sortBudgetStatuses(
        statuses,
        budgetOf: (s) => s.budget,
        spentOf: (s) => s.spent,
      );
      expect(statuses[0].id, 'only');
    });

    test('preserves order when ratios are equal', () {
      final statuses = [
        BudgetStatusMock(id: 'first', spent: 5000, budget: 10000), // 0.5
        BudgetStatusMock(id: 'second', spent: 5000, budget: 10000), // 0.5
      ];
      sortBudgetStatuses(
        statuses,
        budgetOf: (s) => s.budget,
        spentOf: (s) => s.spent,
      );
      // Both have the same ratio, so they should stay in original order
      expect(statuses[0].id, 'first');
      expect(statuses[1].id, 'second');
    });
  });
}
