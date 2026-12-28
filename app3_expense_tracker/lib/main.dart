import 'package:flutter/material.dart';

import 'data/transaction_store.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

void main() => runApp(const ExpenseApp());

class ExpenseApp extends StatefulWidget {
  const ExpenseApp({super.key});

  @override
  State<ExpenseApp> createState() => _ExpenseAppState();
}

class _ExpenseAppState extends State<ExpenseApp> {
  final TransactionStore _store = TransactionStore();

  @override
  void dispose() {
    _store.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expense & Budget Tracker',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: HomeScreen(store: _store),
    );
  }
}
