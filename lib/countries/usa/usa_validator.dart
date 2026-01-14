import '../../core/validator.dart';
import 'ssn.dart';
import 'ein.dart';
import 'zip_code.dart';

/// Provides access to USA-specific validators.
///
/// Usage:
/// ```dart
/// Validator.usa.ssn()
/// Validator.usa.ein()
/// Validator.usa.zipCode()
/// ```
class UsaValidator {
  /// Private constructor to prevent instantiation.
  UsaValidator._();

  /// Singleton instance of UsaValidator.
  static final UsaValidator instance = UsaValidator._();

  /// Validates US Social Security Number (SSN).
  ///
  /// [errorMessage] is the custom error message to display on failure.
  Validator<String> ssn([String? errorMessage]) {
    return SsnValidator(errorMessage);
  }

  /// Validates US Employer Identification Number (EIN).
  ///
  /// [errorMessage] is the custom error message to display on failure.
  Validator<String> ein([String? errorMessage]) {
    return EinValidator(errorMessage);
  }

  /// Validates US ZIP code.
  ///
  /// [errorMessage] is the custom error message to display on failure.
  Validator<String> zipCode([String? errorMessage]) {
    return ZipCodeValidator(errorMessage);
  }
}
