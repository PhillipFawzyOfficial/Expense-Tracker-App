import 'package:expense_tracker_app/feature/home/presentation/models/expense_model.dart';
import 'package:expense_tracker_app/feature/home/presentation/views/widgets/chart/chart.dart';
import 'package:expense_tracker_app/feature/home/presentation/views/widgets/expenses_list.dart';
import 'package:flutter/material.dart';

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({
    super.key,
    required this.registeredEpenses,
    required this.removeExpense,
  });

  final List<ExpenseModel> registeredEpenses;
  final Function(ExpenseModel expenseModel) removeExpense;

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
    final width = MediaQuery.of(context).size.width;

    return width < 600
        ? Column(
          children: [
            Chart(expenses: _registeredEpenses),
            Expanded(
              child: ExpensesList(
                onRemoveExpense: widget.removeExpense,
                expenseModel: _registeredEpenses,
              ),
            ),
          ],
        )
        : Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(child: Chart(expenses: _registeredEpenses)),
            Expanded(
              child: ExpensesList(
                onRemoveExpense: widget.removeExpense,
                expenseModel: _registeredEpenses,
              ),
            ),
          ],
        );
  }
}
