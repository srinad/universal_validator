import '../core/validator.dart';
import '../core/validation_result.dart';

/// Validator that checks if a string is a valid phone number.
///
/// Supports country-specific validation via [country] or [countryCode].
/// If neither is provided, performs basic phone number validation.
class PhoneValidator extends Validator<String> {
  final String? _countryCode;
  final String? _country;
  final bool _allowLandline;
  final String? _errorMessage;

  /// Creates a phone validator.
  ///
  /// [country] is the ISO country code (e.g., 'IN' for India, 'US' for USA).
  /// [countryCode] is deprecated, use [country] instead.
  /// [allowLandline] allows landline numbers (default: true).
  /// [errorMessage] is the custom error message to display on failure.
  PhoneValidator({
    String? country,
    String? countryCode,
    bool allowLandline = true,
    String? errorMessage,
  }) : _country = country,
       _countryCode = countryCode ?? country,
       _allowLandline = allowLandline,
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
    final countryCode = _country ?? _countryCode;
    if (countryCode != null) {
      switch (countryCode.toUpperCase()) {
        case 'IN':
          return _validateIndianPhone(cleaned);
        case 'US':
        case 'USA':
          return _validateUsPhone(cleaned);
        case 'UK':
        case 'GB':
          return _validateUkPhone(cleaned);
        case 'DE':
        case 'FR':
        case 'IT':
        case 'ES':
        case 'NL':
        case 'BE':
        case 'AT':
        case 'CH':
        case 'SE':
        case 'NO':
        case 'DK':
        case 'FI':
        case 'PL':
        case 'PT':
          return _validateEuPhone(cleaned, countryCode);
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
    if (_allowLandline && RegExp(r'^0\d{10,12}$').hasMatch(cleaned)) {
      return ValidationResult.success();
    }

    return ValidationResult.failure(
      _errorMessage ?? 'Please enter a valid Indian phone number',
    );
  }

  /// Validates US phone number format.
  ValidationResult _validateUsPhone(String value) {
    // Remove country code if present (1)
    var cleaned = value;
    if (cleaned.startsWith('1') && cleaned.length == 11) {
      cleaned = cleaned.substring(1);
    }

    // US phone: 10 digits (area code + exchange + number)
    if (RegExp(r'^\d{10}$').hasMatch(cleaned)) {
      // Area code cannot start with 0 or 1
      final areaCode = int.parse(cleaned.substring(0, 1));
      if (areaCode >= 2 && areaCode <= 9) {
        return ValidationResult.success();
      }
    }

    return ValidationResult.failure(
      _errorMessage ?? 'Please enter a valid US phone number',
    );
  }

  /// Validates UK phone number format.
  ValidationResult _validateUkPhone(String value) {
    // Remove country code if present (44)
    var cleaned = value;
    if (cleaned.startsWith('44') && cleaned.length >= 11) {
      cleaned = cleaned.substring(2);
      // Remove leading 0 if present
      if (cleaned.startsWith('0')) {
        cleaned = cleaned.substring(1);
      }
    }

    // UK mobile: starts with 7, 10 digits total
    if (RegExp(r'^7\d{9}$').hasMatch(cleaned)) {
      return ValidationResult.success();
    }

    // UK landline: various formats
    if (_allowLandline) {
      // 10-11 digits, various area codes
      if (RegExp(r'^\d{10,11}$').hasMatch(cleaned)) {
        return ValidationResult.success();
      }
    }

    return ValidationResult.failure(
      _errorMessage ?? 'Please enter a valid UK phone number',
    );
  }

  /// Validates EU phone number format (basic validation).
  ValidationResult _validateEuPhone(String value, String countryCode) {
    // Remove country code prefix
    var cleaned = value;
    final countryCodes = {
      'DE': '49',
      'FR': '33',
      'IT': '39',
      'ES': '34',
      'NL': '31',
      'BE': '32',
      'AT': '43',
      'CH': '41',
      'SE': '46',
      'NO': '47',
      'DK': '45',
      'FI': '358',
      'PL': '48',
      'PT': '351',
    };

    final intlCode = countryCodes[countryCode];
    if (intlCode != null && cleaned.startsWith(intlCode)) {
      cleaned = cleaned.substring(intlCode.length);
      // Remove leading 0 if present
      if (cleaned.startsWith('0')) {
        cleaned = cleaned.substring(1);
      }
    }

    // EU phone numbers typically 8-12 digits
    if (RegExp(r'^\d{8,12}$').hasMatch(cleaned)) {
      return ValidationResult.success();
    }

    return ValidationResult.failure(
      _errorMessage ?? 'Please enter a valid phone number for $countryCode',
    );
  }
}
