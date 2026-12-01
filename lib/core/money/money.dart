const maxAmountKopecks = 9999999999;

int? parseRublesToKopecks(String raw) {
  var text = raw.trim().replaceAll('\u00A0', '').replaceAll(' ', '');
  if (text.isEmpty) return null;
  if (text.startsWith('+')) text = text.substring(1);
  text = text.replaceAll(',', '.');
  if (text.startsWith('-') || text.startsWith('−')) return null;

  final parts = text.split('.');
  if (parts.length > 2) return null;

  final rublesPart = parts[0].isEmpty ? '0' : parts[0];
  if (!RegExp(r'^\d+$').hasMatch(rublesPart)) return null;
  final rubles = int.tryParse(rublesPart);
  if (rubles == null) return null;

  var kopecks = 0;
  if (parts.length == 2 && parts[1].isNotEmpty) {
    final fraction = parts[1];
    if (!RegExp(r'^\d{1,2}$').hasMatch(fraction)) return null;
    kopecks = int.parse(fraction.padRight(2, '0'));
  }

  final amount = rubles * 100 + kopecks;
  if (amount > maxAmountKopecks) return null;
  return amount;
}

String formatKopecks(int kopecks, {bool signed = false}) {
  final negative = kopecks < 0;
  final absolute = kopecks.abs();
  final rubles = _groupDigits(absolute ~/ 100);
  final fraction = (absolute % 100).toString().padLeft(2, '0');
  final body = '$rubles,$fraction\u00A0₽';
  if (negative) return '−$body';
  if (signed && kopecks > 0) return '+$body';
  return body;
}

String formatKopecksForInput(int kopecks) {
  final absolute = kopecks.abs();
  final rubles = absolute ~/ 100;
  final fraction = absolute % 100;
  if (fraction == 0) return rubles.toString();
  return '$rubles,${fraction.toString().padLeft(2, '0')}';
}

String _groupDigits(int value) {
  final digits = value.toString();
  final buffer = StringBuffer();
  for (var index = 0; index < digits.length; index++) {
    if (index > 0 && (digits.length - index) % 3 == 0) {
      buffer.write('\u00A0');
    }
    buffer.write(digits[index]);
  }
  return buffer.toString();
}
