import '../core/validator.dart';
import '../core/validation_result.dart';

/// Validator that checks if a string meets password strength requirements.
class PasswordValidator extends Validator<String> {
  final int _minLength;
  final bool _requireUppercase;
  final bool _requireLowercase;
  final bool _requireNumber;
  final bool _requireSpecialChar;
  final String? _errorMessage;

  /// Creates a password validator.
  ///
  /// [minLength] is the minimum required length (default: 8).
  /// [uppercase] requires at least one uppercase letter (default: true).
  /// [lowercase] requires at least one lowercase letter (default: true).
  /// [number] requires at least one number (default: true).
  /// [specialChar] requires at least one special character (default: false).
  /// [errorMessage] is the custom error message to display on failure.
  PasswordValidator({
    int minLength = 8,
    bool uppercase = true,
    bool lowercase = true,
    bool number = true,
    bool specialChar = false,
    String? errorMessage,
  })  : _minLength = minLength,
        _requireUppercase = uppercase,
        _requireLowercase = lowercase,
        _requireNumber = number,
        _requireSpecialChar = specialChar,
        _errorMessage = errorMessage;

  @override
  ValidationResult validate(String? value) {
    if (value == null || value.isEmpty) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a password',
      );
    }

    // Check minimum length
    if (value.length < _minLength) {
      return ValidationResult.failure(
        _errorMessage ??
            'Password must be at least $_minLength character${_minLength > 1 ? 's' : ''}',
      );
    }

    // Check uppercase requirement
    if (_requireUppercase && !value.contains(RegExp(r'[A-Z]'))) {
      return ValidationResult.failure(
        _errorMessage ?? 'Password must contain at least one uppercase letter',
      );
    }

    // Check lowercase requirement
    if (_requireLowercase && !value.contains(RegExp(r'[a-z]'))) {
      return ValidationResult.failure(
        _errorMessage ?? 'Password must contain at least one lowercase letter',
      );
    }

    // Check number requirement
    if (_requireNumber && !value.contains(RegExp(r'[0-9]'))) {
      return ValidationResult.failure(
        _errorMessage ?? 'Password must contain at least one number',
      );
    }

    // Check special character requirement
    if (_requireSpecialChar &&
        !value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return ValidationResult.failure(
        _errorMessage ??
            'Password must contain at least one special character',
      );
    }

    return ValidationResult.success();
  }
}
