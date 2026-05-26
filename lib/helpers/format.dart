String formatRupiah([Object? value]) {
  final amount = _parseAmount(value) ?? 0;
  final sign = amount < 0 ? '-' : '';
  final digits = amount.abs().toString();
  final formattedDigits = _groupThousands(digits);

  return 'Rp $sign$formattedDigits';
}

int? _parseAmount(Object? value) {
  if (value == null) {
    return null;
  }

  if (value is int) {
    return value;
  }

  if (value is num) {
    return value.toInt();
  }

  if (value is String) {
    final normalized = value.trim().replaceAll(RegExp(r'[^0-9-]'), '');
    if (normalized.isEmpty || normalized == '-') {
      return null;
    }
    return int.tryParse(normalized);
  }

  return int.tryParse(value.toString());
}

String _groupThousands(String digits) {
  final buffer = StringBuffer();

  for (var i = 0; i < digits.length; i++) {
    final remaining = digits.length - i;
    buffer.write(digits[i]);

    if (remaining > 1 && remaining % 3 == 1) {
      buffer.write('.');
    }
  }

  return buffer.toString();
}
