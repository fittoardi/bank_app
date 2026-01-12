// lib/models/transaction_model.dart

class Transaction {
  final String title;
  final String date;
  final String amount;
  final bool isIncome;

  Transaction({
    required this.title,
    required this.date,
    required this.amount,
    required this.isIncome,
  });
}