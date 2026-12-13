import 'package:budget_tracker/models/expense.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('BudgetCalculator sums expenses and computes remaining budget', () {
    const calculator = BudgetCalculator();
    const items = <Expense>[
      Expense(title: 'Groceries', amount: 45.50),
      Expense(title: 'Transit', amount: 14.50),
    ];

    expect(calculator.totalSpent(items), 60.0);
    expect(calculator.remainingBudget(200.0, items), 140.0);
  });
}
