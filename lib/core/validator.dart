import 'validation_result.dart';

/// Base validator class that provides validation logic and chaining capabilities.
///
/// Supports:
/// - Synchronous validation via [validate]
/// - Asynchronous validation via [validateAsync]
/// - Chaining with [and] and [or] operators
/// - Short-circuit evaluation (first failure stops chain)
abstract class Validator<T> {
  /// Validates a value synchronously.
  ///
  /// Returns [ValidationResult] indicating success or failure.
  ValidationResult validate(T? value);

  /// Validates a value asynchronously.
  ///
  /// Returns a Future<ValidationResult>.
  /// Default implementation calls [validate] synchronously.
  Future<ValidationResult> validateAsync(T? value) async {
    return validate(value);
  }

  /// Chains this validator with another using AND logic.
  ///
  /// Both validators must pass for the combined validator to succeed.
  /// Short-circuits on first failure.
  ///
  /// Example:
  /// ```dart
  /// final validator = Validator.required()
  ///   .and(Validator.email());
  /// ```
  Validator<T> and(Validator<T> other) {
    return _AndValidator<T>(this, other);
  }

  /// Chains this validator with another using OR logic.
  ///
  /// At least one validator must pass for the combined validator to succeed.
  /// Short-circuits on first success.
  ///
  /// Example:
  /// ```dart
  /// final validator = Validator.email()
  ///   .or(Validator.phone());
  /// ```
  Validator<T> or(Validator<T> other) {
    return _OrValidator<T>(this, other);
  }
}

/// Internal AND validator that chains two validators.
class _AndValidator<T> extends Validator<T> {
  final Validator<T> _first;
  final Validator<T> _second;

  _AndValidator(this._first, this._second);

  @override
  ValidationResult validate(T? value) {
    final firstResult = _first.validate(value);
    if (!firstResult.isValid) {
      return firstResult; // Short-circuit on first failure
    }
    return _second.validate(value);
  }

  @override
  Future<ValidationResult> validateAsync(T? value) async {
    final firstResult = await _first.validateAsync(value);
    if (!firstResult.isValid) {
      return firstResult; // Short-circuit on first failure
    }
    return _second.validateAsync(value);
  }
}

/// Internal OR validator that chains two validators.
class _OrValidator<T> extends Validator<T> {
  final Validator<T> _first;
  final Validator<T> _second;

  _OrValidator(this._first, this._second);

  @override
  ValidationResult validate(T? value) {
    final firstResult = _first.validate(value);
    if (firstResult.isValid) {
      return firstResult; // Short-circuit on first success
    }
    return _second.validate(value);
  }

  @override
  Future<ValidationResult> validateAsync(T? value) async {
    final firstResult = await _first.validateAsync(value);
    if (firstResult.isValid) {
      return firstResult; // Short-circuit on first success
    }
    return _second.validateAsync(value);
  }
}
