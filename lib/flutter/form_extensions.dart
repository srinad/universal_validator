// ignore: unused_import
import 'package:flutter/material.dart' show FormFieldValidator;
import '../core/validator.dart';

/// Extension on [Validator] to provide Flutter FormField integration.
extension FormFieldValidatorExtension<T> on Validator<T> {
  /// Converts this validator to a Flutter FormFieldValidator.
  ///
  /// Usage:
  /// ```dart
  /// TextFormField(
  ///   validator: Validator.email().toFlutterValidator,
  /// )
  /// ```
  String? Function(T?) get toFlutterValidator {
    return (T? value) {
      final result = validate(value);
      return result.isValid ? null : result.errorMessage;
    };
  }
}
