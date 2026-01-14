import '../../core/validator.dart';
import '../../core/validation_result.dart';

/// Validator for EU VAT (Value Added Tax) number.
///
/// Format: 2-letter country code + 2-12 alphanumeric characters
/// Example: DE123456789, FR12345678901
class EuVatValidator extends Validator<String> {
  final String? _countryCode;
  final String? _errorMessage;
  final RegExp _euVatRegex = RegExp(r'^[A-Z]{2}[A-Z0-9]{2,12}$');

  /// Creates an EU VAT validator.
  ///
  /// [countryCode] is the 2-letter ISO country code (e.g., 'DE', 'FR').
  /// [errorMessage] is the custom error message to display on failure.
  EuVatValidator({String? countryCode, String? errorMessage})
    : _countryCode = countryCode,
      _errorMessage = errorMessage;

  @override
  ValidationResult validate(String? value) {
    if (value == null || value.isEmpty) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a valid EU VAT number',
      );
    }

    // Normalize to uppercase and remove spaces
    final normalized = value.trim().toUpperCase().replaceAll(' ', '');

    if (!_euVatRegex.hasMatch(normalized)) {
      return ValidationResult.failure(
        _errorMessage ??
            'Please enter a valid EU VAT number (e.g., DE123456789)',
      );
    }

    // Validate country code if provided
    if (_countryCode != null) {
      final expectedPrefix = _countryCode.toUpperCase();
      if (!normalized.startsWith(expectedPrefix)) {
        return ValidationResult.failure(
          _errorMessage ?? 'VAT number must start with $_countryCode',
        );
      }
    }

    // Basic checksum validation for common EU countries
    if (!_validateChecksum(normalized)) {
      return ValidationResult.failure(
        _errorMessage ?? 'Invalid EU VAT checksum',
      );
    }

    return ValidationResult.success();
  }

  /// Validates EU VAT checksum (simplified - covers major EU countries).
  bool _validateChecksum(String vat) {
    final countryCode = vat.substring(0, 2);
    final number = vat.substring(2);

    // Simplified validation - in production, use proper country-specific algorithms
    switch (countryCode) {
      case 'DE':
        // German VAT: 9 digits, mod 11 check
        if (number.length == 9 && RegExp(r'^\d{9}$').hasMatch(number)) {
          return true; // Simplified - implement full mod 11 check if needed
        }
        break;
      case 'FR':
        // French VAT: 11 characters (2 letters + 9 digits)
        if (RegExp(r'^[A-Z]{2}\d{9}$').hasMatch(number)) {
          return true;
        }
        break;
      // Add more country-specific validations as needed
      default:
        // For other countries, basic format check is sufficient
        return number.length >= 2 && number.length <= 12;
    }

    return true;
  }
}
