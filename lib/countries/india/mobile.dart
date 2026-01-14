import '../../core/validator.dart';
import '../../core/validation_result.dart';
import '../../core/regex_constants.dart';

/// Validator for Indian mobile number.
///
/// Format: 10 digits starting with 6-9 (e.g., 9876543210)
/// Supports both with and without country code (+91).
class IndianMobileValidator extends Validator<String> {
  final String? _errorMessage;
  final RegExp _mobileRegex = RegExp(RegexConstants.indianMobile);

  /// Creates an Indian mobile validator.
  ///
  /// [errorMessage] is the custom error message to display on failure.
  IndianMobileValidator([this._errorMessage]);

  @override
  ValidationResult validate(String? value) {
    if (value == null || value.isEmpty) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a valid Indian mobile number',
      );
    }

    // Remove spaces, hyphens, and country code
    var cleaned = value.trim().replaceAll(RegExp(r'[\s\-]'), '');

    // Remove +91 or 91 prefix
    if (cleaned.startsWith('+91')) {
      cleaned = cleaned.substring(3);
    } else if (cleaned.startsWith('91') && cleaned.length == 12) {
      cleaned = cleaned.substring(2);
    }

    if (!_mobileRegex.hasMatch(cleaned)) {
      return ValidationResult.failure(
        _errorMessage ??
            'Please enter a valid 10-digit Indian mobile number (starts with 6-9)',
      );
    }

    return ValidationResult.success();
  }
}
