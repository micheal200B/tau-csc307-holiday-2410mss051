import 'package:flutter/foundation.dart' hide Category;

import '../models/transaction.dart';

/// Holds the app's data in memory and tells the screens when it changes.
class TransactionStore extends ChangeNotifier {
  final List<Transaction> _items = [];
  double _monthlyBudget = 50000;

  List<Transaction> get items => List.unmodifiable(_items);
  double get monthlyBudget => _monthlyBudget;

  double get totalIncome => _sum(_items.where((t) => t.isIncome));
  double get totalExpense => _sum(_items.where((t) => !t.isIncome));
  double get balance => totalIncome - totalExpense;

  double get spentThisMonth {
    final now = DateTime.now();
    return _sum(_items.where((t) =>
        !t.isIncome &&
        t.date.year == now.year &&
        t.date.month == now.month));
  }

  double _sum(Iterable<Transaction> list) =>
      list.fold(0, (total, t) => total + t.amount);

  void add(Transaction item) {
    _items.add(item);
    _items.sort((a, b) => b.date.compareTo(a.date));
    notifyListeners();
  }

  /// Returns the old position so that Undo can put the item back.
  int remove(Transaction item) {
    final index = _items.indexOf(item);
    if (index != -1) {
      _items.removeAt(index);
      notifyListeners();
    }
    return index;
  }

  void restore(int index, Transaction item) {
    _items.insert(index.clamp(0, _items.length).toInt(), item);
    _items.sort((a, b) => b.date.compareTo(a.date));
    notifyListeners();
  }

  void setBudget(double value) {
    _monthlyBudget = value;
    notifyListeners();
  }
}
