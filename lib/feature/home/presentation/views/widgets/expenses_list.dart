import 'package:expense_tracker_app/feature/home/presentation/models/expense_model.dart';
import 'package:expense_tracker_app/feature/home/presentation/views/widgets/expenses_list_item.dart';
import 'package:flutter/material.dart';

class ExpensesList extends StatelessWidget {
  const ExpensesList({
    super.key,
    required this.expenseModel,
    required this.onRemoveExpense,
  });

  final List<ExpenseModel> expenseModel;
  final void Function(ExpenseModel expenseModel) onRemoveExpense;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: expenseModel.length,
      itemBuilder:
          (context, index) => Dismissible(
            onDismissed: (direction) {
              onRemoveExpense(expenseModel[index]);
            },
            background: Container(
              color: Theme.of(
                context,
              ).colorScheme.error.withValues(alpha: 0.75),
            ),
            key: ValueKey(expenseModel[index]),
            child: ExpensesListItem(expenseModel[index]),
          ),
    );
  }
}
