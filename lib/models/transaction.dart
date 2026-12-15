enum TransactionType {income, expense, transfer}

class Transaction {
    final String id;
    final String title;
    final int amountCents;
    final DateTime date;
    final String category;
    final TransactionType type;
    final String accountId;
    final String? toAccountId;

    const Transaction({
        required this.id,
        required this.title,
        required this.amountCents,
        required this.date,
        required this.category,
        required this.type,
        required this.accountId,
        this.toAccountId,
    });
}