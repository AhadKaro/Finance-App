enum AccountKind { checking, savings, cash, creditCard, loan }

class Account {
  
  final String id;
  final String name;
  final AccountKind kind;

  const Account({
    required this.id,
    required this.name,
    required this.kind
  });

  bool get isLiability =>
    kind == AccountKind.creditCard || kind == AccountKind.loan;
}