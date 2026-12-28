import 'package:flutter/material.dart';

import '../data/transaction_store.dart';
import '../models/transaction.dart';
import '../theme/app_theme.dart';
import '../widgets/budget_card.dart';
import '../widgets/summary_card.dart';
import '../widgets/transaction_tile.dart';
import 'add_transaction_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.store});

  final TransactionStore store;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TransactionType? _type; // null means All
  Category? _category; // null means all categories

  List<Transaction> get _filtered => widget.store.items
      .where((t) => _type == null || t.type == _type)
      .where((t) => _category == null || t.category == _category)
      .toList();

  void _delete(Transaction item) {
    final index = widget.store.remove(item);
    final messenger = ScaffoldMessenger.of(context);

    messenger
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text('"${item.title}" deleted'),
          duration: const Duration(seconds: 4),
          persist: false,
          action: SnackBarAction(
            label: 'UNDO',
            onPressed: () => widget.store.restore(index, item),
          ),
        ),
      );
  }

  Future<void> _openAddScreen() async {
    final item = await Navigator.push<Transaction>(
      context,
      MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
    );
    if (item != null) widget.store.add(item);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Wallet')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddScreen,
        icon: const Icon(Icons.add),
        label: const Text('Add'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: ListenableBuilder(
              listenable: widget.store,
              builder: (context, _) {
                final list = _filtered;

                final header = Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SummaryCard(store: widget.store),
                    const SizedBox(height: 12),
                    BudgetCard(store: widget.store),
                    const SizedBox(height: 20),
                    Text('Transactions',
                        style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 10),
                    _buildFilters(),
                    const SizedBox(height: 12),
                    if (list.isEmpty)
                      const Padding(
                        padding: EdgeInsets.all(32),
                        child: Center(child: Text('No transactions to show')),
                      ),
                  ],
                );

                // Item 0 is the header; the rest are transactions.
                return ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                  itemCount: list.length + 1,
                  itemBuilder: (context, position) {
                    if (position == 0) return header;
                    final item = list[position - 1];

                    return Padding(
                      key: ValueKey(item.id),
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Dismissible(
                        key: ValueKey('swipe-${item.id}'),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          decoration: BoxDecoration(
                            color: AppTheme.expense,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child:
                              const Icon(Icons.delete, color: Colors.white),
                        ),
                        onDismissed: (_) => _delete(item),
                        child: TransactionTile(item: item),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFilters() {
    final categories =
        Category.values.where((c) => _type == null || c.type == _type);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          children: [
            _typeChip('All', null),
            _typeChip('Income', TransactionType.income),
            _typeChip('Expense', TransactionType.expense),
          ],
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final category in categories)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(category.label),
                    selected: _category == category,
                    onSelected: (selected) => setState(
                        () => _category = selected ? category : null),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _typeChip(String label, TransactionType? type) {
    return ChoiceChip(
      label: Text(label),
      selected: _type == type,
      onSelected: (_) => setState(() {
        _type = type;
        _category = null;
      }),
    );
  }
}
