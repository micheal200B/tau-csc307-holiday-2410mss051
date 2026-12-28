import 'package:flutter/material.dart';

import '../models/transaction.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';

class TransactionTile extends StatelessWidget {
  const TransactionTile({super.key, required this.item});

  final Transaction item;

  @override
  Widget build(BuildContext context) {
    final color = item.isIncome ? AppTheme.income : AppTheme.expense;

    return Card(
      margin: EdgeInsets.zero,
      color: Colors.white,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withAlpha(30),
          child: Icon(item.category.icon, color: color),
        ),
        title: Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text('${item.category.label} • ${formatDate(item.date)}'),
        trailing: Text(
          '${item.isIncome ? '+' : '-'}${formatMoney(item.amount)}',
          style: TextStyle(color: color, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
