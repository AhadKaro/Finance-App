import '../models/account.dart';
import '../models/transaction.dart';

int calculateBalance(Account account, List<Transaction> transactions) {
  int balance = 0;

  for (final t in transactions) {
    if (t.accountId == account.id) {
      switch (t.type) {
        case TransactionType.income:
          balance += t.amountCents;
        case TransactionType.expense:
          balance -= t.amountCents;
        case TransactionType.transfer:
          balance -= t.amountCents;
      }
    }

    if (t.toAccountId == account.id) {
      balance += t.amountCents;
    }
  }
  if (account.isLiability) {
    return -balance;
  }
  return balance;
}