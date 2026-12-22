class Money {
  final int cents;

  const Money(this.cents);

  String format() {
    final sign = cents < 0 ? '-' : '';
    final absCents = cents.abs();
    final dollars = absCents ~/ 100;
    final remainder = absCents % 100;
    return '$sign\$${_withCommas(dollars)}.${remainder.toString().padLeft(2, '0')}';
  }

  String _withCommas(int number) {
    final digits = number.toString();
    final buffer = StringBuffer();

    for (var i = 0; i < digits.length; i++) {
      final positionFromEnd = digits.length - i;
      buffer.write(digits[i]);

      if (positionFromEnd > 1 && positionFromEnd % 3 == 1) {
        buffer.write(',');
      }
    }

    return buffer.toString();
  }

  static int? parse(String input) {
    final cleaned = input.trim().replaceAll('\$', '').replaceAll(',', '');
    final match = RegExp(r'^(\d+)(?:\.(\d{1,2}))?$').firstMatch(cleaned);
    if (match == null) return null;

    final dollars = int.parse(match.group(1)!);
    final centsText = (match.group(2) ?? '').padRight(2, '0');
    return dollars * 100 + int.parse(centsText);
  }
}