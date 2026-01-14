import '../../core/validator.dart';
import '../../core/validation_result.dart';

/// Validator for US ZIP code.
///
/// Supports:
/// - 5-digit ZIP: 12345
/// - ZIP+4: 12345-6789
class ZipCodeValidator extends Validator<String> {
  final String? _errorMessage;
  final RegExp _zip5Regex = RegExp(r'^\d{5}$');
  final RegExp _zipPlus4Regex = RegExp(r'^\d{5}-\d{4}$');

  /// Creates a ZIP code validator.
  ///
  /// [errorMessage] is the custom error message to display on failure.
  ZipCodeValidator([this._errorMessage]);

  @override
  ValidationResult validate(String? value) {
    if (value == null || value.isEmpty) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a valid ZIP code',
      );
    }

    final cleaned = value.trim().replaceAll(' ', '');

    // Check 5-digit ZIP or ZIP+4 format
    if (!_zip5Regex.hasMatch(cleaned) && !_zipPlus4Regex.hasMatch(cleaned)) {
      return ValidationResult.failure(
        _errorMessage ??
            'Please enter a valid ZIP code (e.g., 12345 or 12345-6789)',
      );
    }

    return ValidationResult.success();
  }
}
