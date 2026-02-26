/// Shared regex patterns and validation extensions for [String].
extension StringValidationExtension on String {
  /// Common email regex: local@domain.tld (supports common TLDs).
  static final RegExp _emailRegex = RegExp(
    r'^[\w\-\.]+@([\w\-]+\.)+[\w\-]{2,4}$',
  );

  /// Phone regex: digits, +, -, (, ), spaces. Length checked separately.
  static final RegExp _phoneCharsRegex = RegExp(r'^[0-9+\-\(\)\s]+$');

  /// Min/max length for phone (digits only after cleaning).
  static const int _phoneMinLength = 8;
  static const int _phoneMaxLength = 15;

  /// Returns true if this string is a valid email (non-empty and matches pattern).
  bool get isValidEmail {
    final trimmed = trim();
    if (trimmed.isEmpty) return false;
    return _emailRegex.hasMatch(trimmed);
  }

  /// Returns true if this string is a valid phone (optional; when non-empty).
  /// Allows digits, +, -, (, ), spaces; length 8–15 after removing spaces.
  bool get isValidPhone {
    final trimmed = trim();
    if (trimmed.isEmpty) return true;
    if (!_phoneCharsRegex.hasMatch(trimmed)) return false;
    final cleaned = trimmed.replaceAll(RegExp(r'\s+'), '');
    return cleaned.length >= _phoneMinLength &&
        cleaned.length <= _phoneMaxLength;
  }
}
