class CardValidators {
  static bool isCardNumberValid(String v) =>
      v.replaceAll(' ', '').length == 16 &&
      int.tryParse(v.replaceAll(' ', '')) != null;

  static bool isExpiryValid(String v) {
    // MM/YY
    if (v.length != 5 || v[2] != '/') return false;
    final m = int.tryParse(v.substring(0, 2));
    final y = int.tryParse(v.substring(3, 5));
    if (m == null || y == null) return false;
    return m >= 1 && m <= 12;
  }

  static bool isCvvValid(String v) => v.length == 3 && int.tryParse(v) != null;
  static bool isNameValid(String v) => v.trim().length >= 3;

  static String formatCardNumber(String v) {
    final digits = v.replaceAll(RegExp(r'[^0-9]'), '');
    final limited = digits.length > 16 ? digits.substring(0, 16) : digits;
    final parts = <String>[];
    for (var i = 0; i < limited.length; i += 4) {
      final end = (i + 4 < limited.length) ? i + 4 : limited.length;
      parts.add(limited.substring(i, end));
    }
    return parts.join(' ');
  }

  static String formatExpiry(String v) {
    final digits = v.replaceAll(RegExp(r'[^0-9]'), '');
    final limited = digits.length > 4 ? digits.substring(0, 4) : digits;
    if (limited.length <= 2) return limited;
    return '${limited.substring(0, 2)}/${limited.substring(2)}';
  }
}