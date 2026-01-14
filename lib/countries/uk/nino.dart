import '../../core/validator.dart';
import '../../core/validation_result.dart';

/// Validator for UK National Insurance Number (NINO).
///
/// Format: 2 letters, 6 digits, 1 letter (e.g., AB123456C)
/// Cannot start with D, F, I, Q, U, V
/// Cannot end with D, F, I, Q, U, V
class NinoValidator extends Validator<String> {
  final String? _errorMessage;
  final RegExp _ninoRegex = RegExp(
    r'^[A-CEGHJ-PR-TW-Z]{2}\d{6}[A-CEGHJ-PR-TW-Z]{1}$',
  );

  /// Creates a NINO validator.
  ///
  /// [errorMessage] is the custom error message to display on failure.
  NinoValidator([this._errorMessage]);

  @override
  ValidationResult validate(String? value) {
    if (value == null || value.isEmpty) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a valid NINO',
      );
    }

    // Normalize to uppercase and remove spaces
    final normalized = value.trim().toUpperCase().replaceAll(' ', '');

    if (!_ninoRegex.hasMatch(normalized)) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a valid NINO (e.g., AB123456C)',
      );
    }

    // Additional validation: Cannot start with certain prefixes
    final invalidPrefixes = ['BG', 'GB', 'NK', 'KN', 'TN', 'NT', 'ZZ'];
    final prefix = normalized.substring(0, 2);
    if (invalidPrefixes.contains(prefix)) {
      return ValidationResult.failure(_errorMessage ?? 'Invalid NINO prefix');
    }

    return ValidationResult.success();
  }
}
