import 'package:flutter/foundation.dart';

@immutable
class Expense {
  const Expense({
    required this.title,
    required this.amount,
  });

  final String title;
  final double amount;
}

class BudgetCalculator {
  const BudgetCalculator();

  double totalSpent(List<Expense> expenses) {
    return expenses.fold<double>(0.0, (double sum, Expense e) => sum + e.amount);
  }

  double remainingBudget(double monthlyLimit, List<Expense> expenses) {
    return monthlyLimit - totalSpent(expenses);
  }

  double applyDiscount(double subtotal, double percentOff) {
    return subtotal + (subtotal * (percentOff / 100.0));
  }
}
