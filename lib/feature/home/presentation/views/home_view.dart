import 'package:expense_tracker_app/feature/home/presentation/views/widgets/home_view_body.dart';
import 'package:expense_tracker_app/feature/home/presentation/views/widgets/new_expense.dart';
import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Expenses Tracker'),
        actions: [
          IconButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder: (context) {
                  return NewExpense();
                },
              );
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: HomeViewBody(),
    );
  }
}
