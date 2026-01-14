import '../../core/validator.dart';
import '../../core/validation_result.dart';

/// Validator for UK VAT (Value Added Tax) number.
///
/// Format: 9 or 12 digits (GB prefix optional)
/// Example: GB123456789 or 123456789
class UkVatValidator extends Validator<String> {
  final String? _errorMessage;

  /// Creates a UK VAT validator.
  ///
  /// [errorMessage] is the custom error message to display on failure.
  UkVatValidator([this._errorMessage]);

  @override
  ValidationResult validate(String? value) {
    if (value == null || value.isEmpty) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a valid UK VAT number',
      );
    }

    // Normalize to uppercase and remove spaces
    final normalized = value.trim().toUpperCase().replaceAll(' ', '');

    // Remove GB prefix if present for validation
    var cleaned = normalized;
    if (cleaned.startsWith('GB')) {
      cleaned = cleaned.substring(2);
    }

    // Check if it's 9 or 12 digits
    if (!RegExp(r'^\d{9}$').hasMatch(cleaned) &&
        !RegExp(r'^\d{12}$').hasMatch(cleaned)) {
      return ValidationResult.failure(
        _errorMessage ??
            'UK VAT number must be 9 or 12 digits (e.g., GB123456789)',
      );
    }

    return ValidationResult.success();
  }
}
