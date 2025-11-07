// lib/presentation/widgets/phone_formatter.dart
import 'package:flutter/services.dart';

class PhoneInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    final limited = digits.length > 10 ? digits.substring(0, 10) : digits;
    final formatted = _format(limited);
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }

  String _format(String s) {
    if (s.isEmpty) return '';
    final buffer = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i == 4 || i == 7) buffer.write(' ');
      buffer.write(s[i]);
    }
    return buffer.toString();
  }
}

class PhoneFormatter {
  static String format(String input) {
    final digits = input.replaceAll(RegExp(r'\D'), '');
    final limited = digits.length > 10 ? digits.substring(0, 10) : digits;
    return PhoneInputFormatter()
        .formatEditUpdate(
          const TextEditingValue(),
          TextEditingValue(text: limited),
        )
        .text;
  }

  static String clean(String formatted) =>
      formatted.replaceAll(RegExp(r'\D'), '');
}
