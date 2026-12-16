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
}