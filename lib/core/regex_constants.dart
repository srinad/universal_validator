/// Regular expression constants used across validators.
class RegexConstants {
  /// Email validation regex (RFC 5322 compliant, simplified).
  static const String email =
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';

  /// URL validation regex.
  static const String url =
      r'^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$';

  /// Numeric string validation regex.
  static const String numeric = r'^\d+$';

  /// Indian PAN card regex (5 letters, 4 digits, 1 letter).
  static const String pan = r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$';

  /// Indian Aadhaar regex (12 digits).
  static const String aadhaar = r'^\d{12}$';

  /// Indian IFSC code regex (4 letters, 0, 6 digits/letters).
  static const String ifsc = r'^[A-Z]{4}0[A-Z0-9]{6}$';

  /// Indian mobile number regex (starts with 6-9, 10 digits total).
  static const String indianMobile = r'^[6-9]\d{9}$';

  /// Private constructor to prevent instantiation.
  RegexConstants._();
}
