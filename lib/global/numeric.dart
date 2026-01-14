import '../core/validator.dart';
import '../core/validation_result.dart';
import '../core/regex_constants.dart';

/// Validator that checks if a string contains only numeric characters.
class NumericValidator extends Validator<String> {
  final String? _errorMessage;
  final RegExp _numericRegex = RegExp(RegexConstants.numeric);

  /// Creates a numeric validator.
  ///
  /// [errorMessage] is the custom error message to display on failure.
  NumericValidator([this._errorMessage]);

  @override
  ValidationResult validate(String? value) {
    if (value == null || value.isEmpty) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a numeric value',
      );
    }

    if (!_numericRegex.hasMatch(value.trim())) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a numeric value',
      );
    }

    return ValidationResult.success();
  }
}
