import '../models/transaction.dart';
import '../models/account.dart';

const sampleAccounts = [
  Account(id: 'a1', name: 'Checking', kind: AccountKind.checking),
  Account(id: 'a2', name: 'Visa', kind: AccountKind.creditCard),
];

final accountNames = {for (final a in sampleAccounts) a.id: a.name};

final sampleTransactions = [
  Transaction(id: 't1', title: 'Paycheck', amountCents: 200000, date: DateTime(2026, 12, 12),
    category: 'Salary', type: TransactionType.income, accountId: 'a1',),
  Transaction(id: 't2', title: 'Groceries', amountCents: 10000, date: DateTime(2026, 12, 13),
    category: 'Food', type: TransactionType.expense, accountId: 'a1',),
  Transaction(id: 't3', title: 'Gas', amountCents: 5921, date: DateTime(2026, 12, 14),
    category: 'Transport', type: TransactionType.expense, accountId: 'a1',),
  Transaction(id: 't4', title: 'Zelle', amountCents: 1992, date: DateTime(2026, 12, 15),
    category: 'Zelle', type: TransactionType.transfer, accountId: 'a1', toAccountId: 'a2'),
  Transaction(id: 't5', title: 'BJs', amountCents: 4500, date: DateTime(2026, 12, 15),
    category: 'Food', type: TransactionType.expense, accountId: 'a2'),
];