import 'package:expense_tracker_app/feature/home/presentation/models/expense_model.dart';
import 'package:expense_tracker_app/feature/home/presentation/views/widgets/expenses_list.dart';
import 'package:flutter/material.dart';

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({super.key, required this.registeredEpenses});

  final List<ExpenseModel> registeredEpenses;

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  late List<ExpenseModel> _registeredEpenses;

  @override
  void initState() {
    super.initState();
    _registeredEpenses = widget.registeredEpenses;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(child: ExpensesList(expenseModel: _registeredEpenses)),
      ],
    );
  }
}
