import '../core/validator.dart';
import '../core/validation_result.dart';
import '../countries/india/gst.dart';
import '../countries/usa/ein.dart';
import '../countries/uk/vat.dart';
import '../countries/eu/vat.dart';
import '../countries/eu/iban.dart';

/// Validator for tax ID numbers across different countries.
///
/// Supports:
/// - India: GST
/// - USA: EIN
/// - UK: VAT
/// - EU: VAT (with country code)
class TaxIdValidator extends Validator<String> {
  final String _country;
  final String? _errorMessage;

  /// Creates a tax ID validator.
  ///
  /// [country] is the ISO country code (e.g., 'IN', 'US', 'UK', 'DE').
  /// [errorMessage] is the custom error message to display on failure.
  TaxIdValidator({required String country, String? errorMessage})
    : _country = country.toUpperCase(),
      _errorMessage = errorMessage;

  @override
  ValidationResult validate(String? value) {
    if (value == null || value.isEmpty) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a valid tax ID',
      );
    }

    switch (_country) {
      case 'IN':
        return GstValidator(_errorMessage).validate(value);
      case 'US':
      case 'USA':
        return EinValidator(_errorMessage).validate(value);
      case 'UK':
      case 'GB':
        return UkVatValidator(_errorMessage).validate(value);
      case 'DE':
      case 'FR':
      case 'IT':
      case 'ES':
      case 'NL':
      case 'BE':
      case 'AT':
      case 'CH':
      case 'SE':
      case 'NO':
      case 'DK':
      case 'FI':
      case 'PL':
      case 'PT':
        // EU countries
        return EuVatValidator(
          countryCode: _country,
          errorMessage: _errorMessage,
        ).validate(value);
      default:
        return ValidationResult.failure(
          _errorMessage ??
              'Tax ID validation not supported for country: $_country',
        );
    }
  }
}

/// Validator for business ID numbers across different countries.
///
/// Supports:
/// - India: PAN
/// - USA: EIN
/// - UK: VAT
class BusinessIdValidator extends Validator<String> {
  final String _country;
  final String? _errorMessage;

  /// Creates a business ID validator.
  ///
  /// [country] is the ISO country code (e.g., 'IN', 'US', 'UK').
  /// [errorMessage] is the custom error message to display on failure.
  BusinessIdValidator({required String country, String? errorMessage})
    : _country = country.toUpperCase(),
      _errorMessage = errorMessage;

  @override
  ValidationResult validate(String? value) {
    if (value == null || value.isEmpty) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a valid business ID',
      );
    }

    switch (_country) {
      case 'IN':
        // Use PAN for India business ID
        return TaxIdValidator(
          country: 'IN',
          errorMessage: _errorMessage,
        ).validate(value);
      case 'US':
      case 'USA':
        return EinValidator(_errorMessage).validate(value);
      case 'UK':
      case 'GB':
        return UkVatValidator(_errorMessage).validate(value);
      default:
        return ValidationResult.failure(
          _errorMessage ??
              'Business ID validation not supported for country: $_country',
        );
    }
  }
}

/// Validator for bank account numbers across different countries/regions.
///
/// Supports:
/// - EU: IBAN
/// - India: IFSC + Account Number (basic validation)
class BankAccountValidator extends Validator<String> {
  final String _country;
  final String? _errorMessage;

  /// Creates a bank account validator.
  ///
  /// [country] is the ISO country code or region (e.g., 'EU', 'IN', 'US').
  /// [errorMessage] is the custom error message to display on failure.
  BankAccountValidator({required String country, String? errorMessage})
    : _country = country.toUpperCase(),
      _errorMessage = errorMessage;

  @override
  ValidationResult validate(String? value) {
    if (value == null || value.isEmpty) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a valid bank account number',
      );
    }

    switch (_country) {
      case 'EU':
      case 'GB':
      case 'DE':
      case 'FR':
      case 'IT':
      case 'ES':
      case 'NL':
      case 'BE':
      case 'AT':
      case 'CH':
      case 'SE':
      case 'NO':
      case 'DK':
      case 'FI':
      case 'PL':
      case 'PT':
        // Use IBAN for EU countries
        return IbanValidator(_errorMessage).validate(value);
      case 'IN':
        // Basic validation for Indian account numbers (10-18 digits)
        final cleaned = value.replaceAll(RegExp(r'[\s\-]'), '');
        if (RegExp(r'^\d{10,18}$').hasMatch(cleaned)) {
          return ValidationResult.success();
        }
        return ValidationResult.failure(
          _errorMessage ?? 'Indian bank account must be 10-18 digits',
        );
      case 'US':
      case 'USA':
        // US account numbers are typically 10-17 digits
        final cleaned = value.replaceAll(RegExp(r'[\s\-]'), '');
        if (RegExp(r'^\d{10,17}$').hasMatch(cleaned)) {
          return ValidationResult.success();
        }
        return ValidationResult.failure(
          _errorMessage ?? 'US bank account must be 10-17 digits',
        );
      default:
        return ValidationResult.failure(
          _errorMessage ??
              'Bank account validation not supported for country: $_country',
        );
    }
  }
}
