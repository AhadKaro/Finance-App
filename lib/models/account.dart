enum AccountKind { checking, savings, cash, creditCard, loan }

class Account {
  final String id;
  final String name;
  final double kind;

  const Account({
    required this.id,
    required this.name,
    required this.kind
  });
}