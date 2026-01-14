import '../core/validator.dart';
import '../core/validation_result.dart';
import '../core/regex_constants.dart';

/// Validator that checks if a string is a valid email address.
class EmailValidator extends Validator<String> {
  final String? _errorMessage;
  final RegExp _emailRegex = RegExp(RegexConstants.email);

  /// Creates an email validator.
  ///
  /// [errorMessage] is the custom error message to display on failure.
  EmailValidator([this._errorMessage]);

  @override
  ValidationResult validate(String? value) {
    if (value == null || value.isEmpty) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a valid email address',
      );
    }

    if (!_emailRegex.hasMatch(value.trim())) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a valid email address',
      );
    }

    return ValidationResult.success();
  }
}
