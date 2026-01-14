/// Represents the result of a validation operation.
///
/// Contains:
/// - [isValid]: Whether the validation passed
/// - [errorMessage]: The error message if validation failed, null if valid
class ValidationResult {
  /// Whether the validation passed.
  final bool isValid;

  /// The error message if validation failed, null if valid.
  final String? errorMessage;

  /// Creates a validation result.
  ///
  /// [isValid] indicates whether validation passed.
  /// [errorMessage] is the error message if validation failed.
  const ValidationResult({
    required this.isValid,
    this.errorMessage,
  });

  /// Creates a successful validation result.
  const ValidationResult.success()
      : isValid = true,
        errorMessage = null;

  /// Creates a failed validation result with an error message.
  const ValidationResult.failure(this.errorMessage) : isValid = false;

  @override
  String toString() =>
      isValid ? 'ValidationResult.success' : 'ValidationResult.failure($errorMessage)';
}
