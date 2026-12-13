import 'package:material_ui/material_ui.dart';

import '../models/expense.dart';

class BudgetScreen extends StatefulWidget {
  const BudgetScreen({
    this.monthlyLimit = 500.0,
    super.key,
  });

  final double monthlyLimit;

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen> {
  final BudgetCalculator _calculator = const BudgetCalculator();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final List<Expense> _expenses = <Expense>[];

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _addExpense() {
    final title = _titleController.text.trim();
    final amount = double.tryParse(_amountController.text.trim());
    if (title.isEmpty || amount == null || amount <= 0) {
      return;
    }
    setState(() {
      _expenses.add(Expense(title: title, amount: amount));
      _titleController.clear();
      _amountController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final total = _calculator.totalSpent(_expenses);
    final remaining = _calculator.remainingBudget(widget.monthlyLimit, _expenses);

    return Scaffold(
      appBar: AppBar(title: const Text('Budget Tracker')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Spent: \$${total.toStringAsFixed(2)}',
                      key: const Key('spent_text'),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Remaining: \$${remaining.toStringAsFixed(2)}',
                      key: const Key('remaining_text'),
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              key: const Key('title_field'),
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Expense title'),
            ),
            const SizedBox(height: 8),
            TextField(
              key: const Key('amount_field'),
              controller: _amountController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Amount'),
            ),
            const SizedBox(height: 12),
            FilledButton(
              key: const Key('add_expense_button'),
              onPressed: _addExpense,
              child: const Text('Add Expense'),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _expenses.isEmpty
                  ? const Center(child: Text('No expenses recorded yet'))
                  : ListView.builder(
                      itemCount: _expenses.length,
                      itemBuilder: (BuildContext context, int index) {
                        final expense = _expenses[index];
                        return ListTile(
                          title: Text(expense.title),
                          trailing: Text('\$${expense.amount.toStringAsFixed(2)}'),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
