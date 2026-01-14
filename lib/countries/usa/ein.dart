import '../../core/validator.dart';
import '../../core/validation_result.dart';

/// Validator for US Employer Identification Number (EIN).
///
/// Format: XX-XXXXXXX (9 digits)
/// Example: 12-3456789
class EinValidator extends Validator<String> {
  final String? _errorMessage;
  final RegExp _einNoDashRegex = RegExp(r'^\d{9}$');

  /// Creates an EIN validator.
  ///
  /// [errorMessage] is the custom error message to display on failure.
  EinValidator([this._errorMessage]);

  @override
  ValidationResult validate(String? value) {
    if (value == null || value.isEmpty) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a valid EIN',
      );
    }

    final cleaned = value.trim().replaceAll(RegExp(r'[\s\-]'), '');

    // Check if it's 9 digits
    if (!_einNoDashRegex.hasMatch(cleaned)) {
      return ValidationResult.failure(
        _errorMessage ?? 'EIN must be 9 digits (e.g., 12-3456789)',
      );
    }

    // EIN cannot start with certain prefixes
    final prefix = int.parse(cleaned.substring(0, 2));
    final invalidPrefixes = [
      0,
      7,
      8,
      9,
      17,
      18,
      19,
      28,
      29,
      49,
      69,
      70,
      78,
      79,
      88,
      89,
      96,
      97,
    ];
    if (invalidPrefixes.contains(prefix)) {
      return ValidationResult.failure(_errorMessage ?? 'Invalid EIN prefix');
    }

    return ValidationResult.success();
  }
}
