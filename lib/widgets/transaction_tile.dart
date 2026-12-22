import 'package:material_ui/material_ui.dart';
import '../models/money.dart';
import '../models/transaction.dart';

class TransactionTile extends StatelessWidget {
  final Transaction transaction;
  final Map<String, String> accountNames;
  final String? viewingAccountId;

  const TransactionTile({
    super.key, 
    required this.transaction, 
    required this.accountNames,
    this.viewingAccountId,
  });

  int _signedCents() {
    final cents = transaction.amountCents;
    switch (transaction.type) {
      case TransactionType.income: return cents;
      case TransactionType.expense: return -cents;
      case TransactionType.transfer: 
        if (viewingAccountId == transaction.accountId) return -cents;
        return cents;
    }
  }

  String _subtitle() {
    if (transaction.type != TransactionType.transfer) {
      return transaction.category;
    }
    final from = accountNames[transaction.accountId] ?? 'Unknown';
    final to = accountNames[transaction.toAccountId] ?? 'Unknown';
    return '$from → $to';
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final icon = switch (transaction.type) {
      TransactionType.income => Icons.south_west,
      TransactionType.expense => Icons.north_east,
      TransactionType.transfer => Icons.swap_horiz,
    };


    final isIncome = transaction.type == TransactionType.income;
    final signedCents = _signedCents();
    final date = MaterialLocalizations.of(context).formatShortMonthDay(transaction.date);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: colors.primaryContainer,
          child: Icon(icon, color: colors.onPrimaryContainer),
        ),
        title: Text(transaction.title),
        subtitle: Text('${_subtitle()} • $date'),
        trailing: Text(
          Money(signedCents).format(),
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: isIncome ? Colors.green.shade600 : colors.onSurface,
          ),
        ),
      ),
    );
  }
}