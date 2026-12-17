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

int totalAssets(List<Account> accounts, List<Transaction> transactions) {
  int total = 0;
  for (final account in accounts) {
    if (!account.isLiability) {
      total += calculateBalance(account, transactions);
    }
  }
  return total;
}

int totalOwed(List<Account> accounts, List<Transaction> transactions) {
  int owed = 0;
  for (final account in accounts) {
    if (account.isLiability) {
      owed += calculateBalance(account, transactions);
    }
  }
  return owed;
}

int netWorth(List<Account> accounts, List<Transaction> transactions) {
  return totalAssets(accounts, transactions) - totalOwed(accounts, transactions);
}