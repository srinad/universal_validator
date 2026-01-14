import '../../core/validator.dart';
import '../../core/validation_result.dart';

/// Validator for EU IBAN (International Bank Account Number).
///
/// Format: 2-letter country code + 2 check digits + up to 30 alphanumeric characters
/// Example: GB82WEST12345698765432
class IbanValidator extends Validator<String> {
  final String? _errorMessage;
  final RegExp _ibanRegex = RegExp(r'^[A-Z]{2}\d{2}[A-Z0-9]{4,30}$');

  /// Creates an IBAN validator.
  ///
  /// [errorMessage] is the custom error message to display on failure.
  IbanValidator([this._errorMessage]);

  @override
  ValidationResult validate(String? value) {
    if (value == null || value.isEmpty) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a valid IBAN',
      );
    }

    // Normalize to uppercase and remove spaces
    final normalized = value.trim().toUpperCase().replaceAll(' ', '');

    // Basic format check
    if (!_ibanRegex.hasMatch(normalized)) {
      return ValidationResult.failure(
        _errorMessage ??
            'Please enter a valid IBAN (e.g., GB82WEST12345698765432)',
      );
    }

    // IBAN length validation (country-specific)
    if (!_validateIbanLength(normalized)) {
      return ValidationResult.failure(
        _errorMessage ?? 'Invalid IBAN length for country',
      );
    }

    // Mod 97 checksum validation
    if (!_validateChecksum(normalized)) {
      return ValidationResult.failure(_errorMessage ?? 'Invalid IBAN checksum');
    }

    return ValidationResult.success();
  }

  /// Validates IBAN length based on country.
  bool _validateIbanLength(String iban) {
    final countryCode = iban.substring(0, 2);
    final length = iban.length;

    // Standard IBAN lengths by country
    final countryLengths = {
      'GB': 22, // UK
      'DE': 22, // Germany
      'FR': 27, // France
      'IT': 27, // Italy
      'ES': 24, // Spain
      'NL': 18, // Netherlands
      'BE': 16, // Belgium
      'AT': 20, // Austria
      'CH': 21, // Switzerland
      'SE': 24, // Sweden
      'NO': 15, // Norway
      'DK': 18, // Denmark
      'FI': 18, // Finland
      'PL': 28, // Poland
      'PT': 25, // Portugal
    };

    final expectedLength = countryLengths[countryCode];
    if (expectedLength != null) {
      return length == expectedLength;
    }

    // Default: 15-34 characters (IBAN standard range)
    return length >= 15 && length <= 34;
  }

  /// Validates IBAN checksum using mod 97 algorithm.
  bool _validateChecksum(String iban) {
    // Move first 4 characters to end
    final rearranged = iban.substring(4) + iban.substring(0, 4);

    // Convert letters to numbers (A=10, B=11, ..., Z=35)
    final buffer = StringBuffer();
    for (var char in rearranged.split('')) {
      if (RegExp(r'[0-9]').hasMatch(char)) {
        buffer.write(char);
      } else {
        buffer.write((char.codeUnitAt(0) - 55).toString());
      }
    }

    // Calculate mod 97
    final numberString = buffer.toString();
    var remainder = 0;
    for (var i = 0; i < numberString.length; i += 7) {
      final chunk = numberString.substring(
        i,
        i + 7 > numberString.length ? numberString.length : i + 7,
      );
      remainder = (remainder * 10000000 + int.parse(chunk)) % 97;
    }

    return remainder == 1;
  }
}
