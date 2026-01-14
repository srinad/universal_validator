import '../core/validator.dart';
import '../core/validation_result.dart';

/// Validator that checks if a value is not null and not empty.
class RequiredValidator extends Validator<String> {
  final String? _errorMessage;

  /// Creates a required validator.
  ///
  /// [errorMessage] is the custom error message to display on failure.
  RequiredValidator([this._errorMessage]);

  @override
  ValidationResult validate(String? value) {
    if (value == null || value.trim().isEmpty) {
      return ValidationResult.failure(
        _errorMessage ?? 'This field is required',
      );
    }
    return ValidationResult.success();
  }
}
