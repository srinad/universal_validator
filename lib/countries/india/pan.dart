import '../../core/validator.dart';
import '../../core/validation_result.dart';
import '../../core/regex_constants.dart';

/// Validator for Indian PAN (Permanent Account Number) card.
///
/// Format: 5 letters, 4 digits, 1 letter (e.g., ABCDE1234F)
/// Automatically converts input to uppercase.
class PanValidator extends Validator<String> {
  final String? _errorMessage;
  final RegExp _panRegex = RegExp(RegexConstants.pan);

  /// Creates a PAN validator.
  ///
  /// [errorMessage] is the custom error message to display on failure.
  PanValidator([this._errorMessage]);

  @override
  ValidationResult validate(String? value) {
    if (value == null || value.isEmpty) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a valid PAN number',
      );
    }

    // Normalize to uppercase and remove spaces
    final normalized = value.trim().toUpperCase().replaceAll(' ', '');

    if (!_panRegex.hasMatch(normalized)) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a valid PAN number (e.g., ABCDE1234F)',
      );
    }

    return ValidationResult.success();
  }
}
