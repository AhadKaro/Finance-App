import '../models/account.dart';
import '../models/transaction.dart';

double calculateBalance(Account account, List<Transaction> transactions) {
  double balance = 0;

  for (final t in transactions) {
    if (t.accountId == account.id) {
      switch (t.type) {
        case TransactionType.income:
          balance += t.amount;
        case TransactionType.expense:
          balance -= t.amount;
        case TransactionType.transfer:
          balance -= t.amount;
      }
    }

    if (t.toAccountId == account.id) {
      balance += t.amount;
    }
  }

  return balance;
}