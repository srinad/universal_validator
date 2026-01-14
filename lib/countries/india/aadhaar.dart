import '../../core/validator.dart';
import '../../core/validation_result.dart';
import '../../core/regex_constants.dart';

/// Validator for Indian Aadhaar number.
///
/// Format: 12 digits (e.g., 123456789012)
/// Note: Aadhaar numbers should not start with 0 or 1, but this validator
/// accepts any 12-digit number for basic format validation.
class AadhaarValidator extends Validator<String> {
  final String? _errorMessage;
  final RegExp _aadhaarRegex = RegExp(RegexConstants.aadhaar);

  /// Creates an Aadhaar validator.
  ///
  /// [errorMessage] is the custom error message to display on failure.
  AadhaarValidator([this._errorMessage]);

  @override
  ValidationResult validate(String? value) {
    if (value == null || value.isEmpty) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a valid Aadhaar number',
      );
    }

    // Remove spaces and hyphens
    final cleaned = value.trim().replaceAll(RegExp(r'[\s\-]'), '');

    if (!_aadhaarRegex.hasMatch(cleaned)) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a valid 12-digit Aadhaar number',
      );
    }

    // Additional validation: Aadhaar should not start with 0
    if (cleaned.startsWith('0')) {
      return ValidationResult.failure(
        _errorMessage ?? 'Aadhaar number cannot start with 0',
      );
    }

    return ValidationResult.success();
  }
}
