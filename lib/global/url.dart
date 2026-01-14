import '../core/validator.dart';
import '../core/validation_result.dart';
import '../core/regex_constants.dart';

/// Validator that checks if a string is a valid URL.
class UrlValidator extends Validator<String> {
  final String? _errorMessage;
  final RegExp _urlRegex = RegExp(RegexConstants.url);

  /// Creates a URL validator.
  ///
  /// [errorMessage] is the custom error message to display on failure.
  UrlValidator([this._errorMessage]);

  @override
  ValidationResult validate(String? value) {
    if (value == null || value.isEmpty) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a valid URL',
      );
    }

    if (!_urlRegex.hasMatch(value.trim())) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a valid URL',
      );
    }

    return ValidationResult.success();
  }
}
