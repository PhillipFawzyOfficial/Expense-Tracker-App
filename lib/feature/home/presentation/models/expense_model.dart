import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

const uuid = Uuid();

final format = DateFormat.yMd();

enum Categoty { food, travel, leisure, work }

class ExpenseModel {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final Categoty categoty;

  ExpenseModel({
    required this.title,
    required this.amount,
    required this.date,
    required this.categoty,
  }) : id = uuid.v4();
}
