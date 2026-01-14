import '../core/validator.dart';
import '../core/validation_result.dart';

/// Validator that checks if a string is a valid phone number.
///
/// Supports country-specific validation via [countryCode].
/// If [countryCode] is not provided, performs basic phone number validation.
class PhoneValidator extends Validator<String> {
  final String? _countryCode;
  final String? _errorMessage;

  /// Creates a phone validator.
  ///
  /// [countryCode] is the ISO country code (e.g., 'IN' for India).
  /// [errorMessage] is the custom error message to display on failure.
  PhoneValidator({String? countryCode, String? errorMessage})
      : _countryCode = countryCode,
        _errorMessage = errorMessage;

  @override
  ValidationResult validate(String? value) {
    if (value == null || value.isEmpty) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a valid phone number',
      );
    }

    // Remove common phone number formatting characters
    final cleaned = value.replaceAll(RegExp(r'[\s\-\(\)\+]'), '');

    // Country-specific validation
    final countryCode = _countryCode;
    if (countryCode != null) {
      switch (countryCode.toUpperCase()) {
        case 'IN':
          return _validateIndianPhone(cleaned);
        // Add more countries as needed
        default:
          break;
      }
    }

    // Generic phone validation (10-15 digits)
    if (!RegExp(r'^\d{10,15}$').hasMatch(cleaned)) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a valid phone number',
      );
    }

    return ValidationResult.success();
  }

  /// Validates Indian phone number format.
  ValidationResult _validateIndianPhone(String value) {
    // Remove country code if present (91 or +91)
    var cleaned = value;
    if (cleaned.startsWith('91') && cleaned.length == 12) {
      cleaned = cleaned.substring(2);
    }

    // Indian mobile: starts with 6-9, 10 digits total
    if (RegExp(r'^[6-9]\d{9}$').hasMatch(cleaned)) {
      return ValidationResult.success();
    }

    // Indian landline: starts with 0, then area code, then 6-8 digits
    if (RegExp(r'^0\d{10,12}$').hasMatch(cleaned)) {
      return ValidationResult.success();
    }

    return ValidationResult.failure(
      _errorMessage ?? 'Please enter a valid Indian phone number',
    );
  }
}
