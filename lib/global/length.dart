import '../core/validator.dart';
import '../core/validation_result.dart';

/// Validator that checks if a string meets minimum and/or maximum length requirements.
class LengthValidator extends Validator<String> {
  final int? _minLength;
  final int? _maxLength;
  final String? _errorMessage;

  /// Creates a length validator.
  ///
  /// [minLength] is the minimum required length (inclusive).
  /// [maxLength] is the maximum allowed length (inclusive).
  /// [errorMessage] is the custom error message to display on failure.
  ///
  /// At least one of [minLength] or [maxLength] must be provided.
  LengthValidator({
    int? minLength,
    int? maxLength,
    String? errorMessage,
  })  : _minLength = minLength,
        _maxLength = maxLength,
        _errorMessage = errorMessage {
    assert(
      minLength != null || maxLength != null,
      'At least one of minLength or maxLength must be provided',
    );
  }

  @override
  ValidationResult validate(String? value) {
    if (value == null) {
      value = '';
    }

    final length = value.length;

    final minLength = _minLength;
    if (minLength != null && length < minLength) {
      return ValidationResult.failure(
        _errorMessage ??
            'Must be at least $minLength character${minLength > 1 ? 's' : ''}',
      );
    }

    final maxLength = _maxLength;
    if (maxLength != null && length > maxLength) {
      return ValidationResult.failure(
        _errorMessage ??
            'Must be at most $maxLength character${maxLength > 1 ? 's' : ''}',
      );
    }

    return ValidationResult.success();
  }
}

/// Validator that checks if a string meets minimum length requirement.
class MinLengthValidator extends Validator<String> {
  final int _minLength;
  final String? _errorMessage;

  /// Creates a minimum length validator.
  ///
  /// [minLength] is the minimum required length (inclusive).
  /// [errorMessage] is the custom error message to display on failure.
  MinLengthValidator(this._minLength, [this._errorMessage]);

  @override
  ValidationResult validate(String? value) {
    if (value == null || value.length < _minLength) {
      return ValidationResult.failure(
        _errorMessage ??
            'Must be at least $_minLength character${_minLength > 1 ? 's' : ''}',
      );
    }
    return ValidationResult.success();
  }
}

/// Validator that checks if a string meets maximum length requirement.
class MaxLengthValidator extends Validator<String> {
  final int _maxLength;
  final String? _errorMessage;

  /// Creates a maximum length validator.
  ///
  /// [maxLength] is the maximum allowed length (inclusive).
  /// [errorMessage] is the custom error message to display on failure.
  MaxLengthValidator(this._maxLength, [this._errorMessage]);

  @override
  ValidationResult validate(String? value) {
    if (value == null) {
      return ValidationResult.success();
    }

    if (value.length > _maxLength) {
      return ValidationResult.failure(
        _errorMessage ??
            'Must be at most $_maxLength character${_maxLength > 1 ? 's' : ''}',
      );
    }
    return ValidationResult.success();
  }
}
