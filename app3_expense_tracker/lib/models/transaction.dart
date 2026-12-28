import 'package:flutter/material.dart';

enum TransactionType { income, expense }

enum Category {
  salary('Salary', Icons.work_outline, TransactionType.income),
  allowance('Allowance', Icons.card_giftcard, TransactionType.income),
  business('Business', Icons.storefront, TransactionType.income),
  otherIncome('Other income', Icons.add_card, TransactionType.income),
  food('Food', Icons.restaurant, TransactionType.expense),
  transport('Transport', Icons.directions_bus, TransactionType.expense),
  school('School', Icons.school, TransactionType.expense),
  data('Data & Airtime', Icons.wifi, TransactionType.expense),
  bills('Bills', Icons.receipt_long, TransactionType.expense),
  shopping('Shopping', Icons.shopping_bag_outlined, TransactionType.expense),
  otherExpense('Other expense', Icons.more_horiz, TransactionType.expense);

  const Category(this.label, this.icon, this.type);

  final String label;
  final IconData icon;
  final TransactionType type;
}

class Transaction {
  const Transaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
  });

  final String id;
  final String title;
  final double amount;
  final Category category;
  final DateTime date;

  TransactionType get type => category.type;
  bool get isIncome => type == TransactionType.income;
}
