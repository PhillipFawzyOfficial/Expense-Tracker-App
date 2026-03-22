import 'package:expense_tracker_app/feature/home/presentation/models/expense_model.dart';
import 'package:expense_tracker_app/feature/home/presentation/views/widgets/expenses_list.dart';
import 'package:flutter/material.dart';

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({super.key});

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  final List<ExpenseModel> _registeredEpenses = [
    ExpenseModel(
      title: 'Flutter',
      amount: 19.99,
      date: DateTime.now(),
      categoty: Categoty.work,
    ),
    ExpenseModel(
      title: 'Cinema',
      amount: 15,
      date: DateTime.now(),
      categoty: Categoty.leisure,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(child: ExpensesList(expenseModel: _registeredEpenses)),
      ],
    );
  }
}
