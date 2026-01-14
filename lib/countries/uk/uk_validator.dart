import '../../core/validator.dart';
import 'nino.dart';
import 'vat.dart';

/// Provides access to UK-specific validators.
///
/// Usage:
/// ```dart
/// Validator.uk.nino()
/// Validator.uk.vat()
/// ```
class UkValidator {
  /// Private constructor to prevent instantiation.
  UkValidator._();

  /// Singleton instance of UkValidator.
  static final UkValidator instance = UkValidator._();

  /// Validates UK National Insurance Number (NINO).
  ///
  /// [errorMessage] is the custom error message to display on failure.
  Validator<String> nino([String? errorMessage]) {
    return NinoValidator(errorMessage);
  }

  /// Validates UK VAT (Value Added Tax) number.
  ///
  /// [errorMessage] is the custom error message to display on failure.
  Validator<String> vat([String? errorMessage]) {
    return UkVatValidator(errorMessage);
  }
}
