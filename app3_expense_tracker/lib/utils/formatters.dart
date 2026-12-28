const _months = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

String formatMoney(double value) {
  final parts = value.abs().toStringAsFixed(2).split('.');
  final whole = parts[0].replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (match) => ',',
  );
  final sign = value < 0 ? '-' : '';
  return '$sign₦$whole.${parts[1]}';
}

String formatDate(DateTime date) =>
    '${date.day} ${_months[date.month - 1]} ${date.year}';
