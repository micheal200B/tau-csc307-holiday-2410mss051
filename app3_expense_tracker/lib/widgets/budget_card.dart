import 'package:flutter/material.dart';

import '../data/transaction_store.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';

class BudgetCard extends StatelessWidget {
  const BudgetCard({super.key, required this.store});

  final TransactionStore store;

  Future<void> _editBudget(BuildContext context) async {
    var input = store.monthlyBudget.toStringAsFixed(0);

    final value = await showDialog<double>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Monthly budget'),
        content: TextFormField(
          initialValue: input,
          autofocus: true,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(prefixText: '₦ '),
          onChanged: (text) => input = text,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(
                context, double.tryParse(input.replaceAll(',', ''))),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (value != null && value > 0 && value.isFinite) store.setBudget(value);
  }

  @override
  Widget build(BuildContext context) {
    final spent = store.spentThisMonth;
    final left = store.monthlyBudget - spent;
    final progress = (spent / store.monthlyBudget).clamp(0.0, 1.0).toDouble();

    return Card(
      margin: EdgeInsets.zero,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 8, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Budget this month: ${formatMoney(store.monthlyBudget)}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton(
                  tooltip: 'Edit budget',
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: () => _editBudget(context),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 10,
                borderRadius: BorderRadius.circular(8),
                color: left < 0 ? AppTheme.expense : AppTheme.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              left < 0
                  ? 'Over budget by ${formatMoney(-left)}'
                  : '${formatMoney(left)} left to spend',
            ),
          ],
        ),
      ),
    );
  }
}
