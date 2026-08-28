class TransactionItem {
  const TransactionItem({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.isCredit,
    required this.isHighlighted,
  });

  final String title;
  final String subtitle;
  final String amount;
  final bool isCredit;
  final bool isHighlighted;
}
