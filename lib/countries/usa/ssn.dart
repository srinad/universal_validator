import '../../core/validator.dart';
import '../../core/validation_result.dart';

/// Validator for US Social Security Number (SSN).
///
/// Format: XXX-XX-XXXX (9 digits)
/// Example: 123-45-6789
class SsnValidator extends Validator<String> {
  final String? _errorMessage;
  final RegExp _ssnNoDashRegex = RegExp(r'^\d{9}$');

  /// Creates an SSN validator.
  ///
  /// [errorMessage] is the custom error message to display on failure.
  SsnValidator([this._errorMessage]);

  @override
  ValidationResult validate(String? value) {
    if (value == null || value.isEmpty) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a valid SSN',
      );
    }

    final cleaned = value.trim().replaceAll(RegExp(r'[\s\-]'), '');

    // Check if it's 9 digits
    if (!_ssnNoDashRegex.hasMatch(cleaned)) {
      return ValidationResult.failure(
        _errorMessage ?? 'SSN must be 9 digits (e.g., 123-45-6789)',
      );
    }

    // Validate SSN rules (cannot start with 000, 666, or 900-999)
    final area = int.parse(cleaned.substring(0, 3));
    if (area == 0 || area == 666 || (area >= 900 && area <= 999)) {
      return ValidationResult.failure(
        _errorMessage ?? 'Invalid SSN area number',
      );
    }

    // Group number cannot be 00
    final group = int.parse(cleaned.substring(3, 5));
    if (group == 0) {
      return ValidationResult.failure(
        _errorMessage ?? 'Invalid SSN group number',
      );
    }

    return ValidationResult.success();
  }
}
