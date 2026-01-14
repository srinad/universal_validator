import '../../core/validator.dart';
import '../../core/validation_result.dart';
import '../../core/regex_constants.dart';

/// Validator for Indian IFSC (Indian Financial System Code).
///
/// Format: 4 letters, 0, 6 alphanumeric characters (e.g., HDFC0001234)
/// Automatically converts input to uppercase.
class IfscValidator extends Validator<String> {
  final String? _errorMessage;
  final RegExp _ifscRegex = RegExp(RegexConstants.ifsc);

  /// Creates an IFSC validator.
  ///
  /// [errorMessage] is the custom error message to display on failure.
  IfscValidator([this._errorMessage]);

  @override
  ValidationResult validate(String? value) {
    if (value == null || value.isEmpty) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a valid IFSC code',
      );
    }

    // Normalize to uppercase and remove spaces
    final normalized = value.trim().toUpperCase().replaceAll(' ', '');

    if (!_ifscRegex.hasMatch(normalized)) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a valid IFSC code (e.g., HDFC0001234)',
      );
    }

    return ValidationResult.success();
  }
}
