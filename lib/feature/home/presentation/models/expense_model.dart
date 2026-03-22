import 'package:uuid/uuid.dart';

const uuid = Uuid();

class ExpenseModel {
  final String id;
  final String title;
  final String amount;
  final DateTime date;

  ExpenseModel({required this.title, required this.amount, required this.date})
    : id = uuid.v4();
}
