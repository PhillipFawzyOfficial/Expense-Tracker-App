import 'package:expense_tracker_app/feature/home/presentation/models/expense_model.dart';
import 'package:expense_tracker_app/feature/home/presentation/views/widgets/home_view_body.dart';
import 'package:expense_tracker_app/feature/home/presentation/views/widgets/new_expense.dart';
import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final List<ExpenseModel> _registeredExpenses = [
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

  void addExpenses(ExpenseModel expenseModel) {
    setState(() {
      _registeredExpenses.add(expenseModel);
    });
  }

  void removeExpenses(ExpenseModel expenseModel) {
    setState(() {
      _registeredExpenses.remove(expenseModel);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Expenses Tracker'),
        actions: [
          IconButton(
            onPressed: () {
              showModalBottomSheet(
                isScrollControlled: true,
                context: context,
                builder: (context) {
                  return NewExpense(addNewExpenses: addExpenses);
                },
              );
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: HomeViewBody(
        removeExpense: removeExpenses,
        registeredEpenses: _registeredExpenses,
      ),
    );
  }
}
