import 'package:expense_tracker_app/feature/home/presentation/models/expense_model.dart';
import 'package:flutter/material.dart';

class ExpensesListItem extends StatelessWidget {
  const ExpensesListItem(this.expenseModel, {super.key});

  final ExpenseModel expenseModel;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          children: [
            Text(
              expenseModel.title,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            SizedBox(height: 4),
            Row(
              children: [
                Text('\$${expenseModel.amount.toStringAsFixed(2)}'),
                Spacer(),
                Row(
                  children: [
                    Icon(categotyIcon[expenseModel.category]),
                    SizedBox(width: 8),
                    Text(expenseModel.formattedData),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
