import 'package:expense_tracker_app/feature/home/presentation/models/expense_model.dart';
import 'package:flutter/material.dart';

class ExpensesList extends StatelessWidget {
  const ExpensesList({super.key, required this.expenseModel});

  final List<ExpenseModel> expenseModel;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: expenseModel.length,
      itemBuilder: (context, index) => Text(expenseModel[index].title),
    );
  }
}
