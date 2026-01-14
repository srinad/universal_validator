import '../../core/validator.dart';
import 'vat.dart';
import 'iban.dart';

/// Provides access to EU-specific validators.
///
/// Usage:
/// ```dart
/// Validator.eu.vat(countryCode: 'DE')
/// Validator.eu.iban()
/// ```
class EuValidator {
  /// Private constructor to prevent instantiation.
  EuValidator._();

  /// Singleton instance of EuValidator.
  static final EuValidator instance = EuValidator._();

  /// Validates EU VAT (Value Added Tax) number.
  ///
  /// [countryCode] is the 2-letter ISO country code (e.g., 'DE', 'FR').
  /// [errorMessage] is the custom error message to display on failure.
  Validator<String> vat({String? countryCode, String? errorMessage}) {
    return EuVatValidator(countryCode: countryCode, errorMessage: errorMessage);
  }

  /// Validates EU IBAN (International Bank Account Number).
  ///
  /// [errorMessage] is the custom error message to display on failure.
  Validator<String> iban([String? errorMessage]) {
    return IbanValidator(errorMessage);
  }
}
