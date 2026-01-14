/// A professional, country-aware form validation library for Dart and Flutter.
///
/// Supports:
/// - Global validators (email, phone, password, required, length, numeric, url)
/// - Country-specific validators (India-first, scalable to all countries)
/// - Works in both pure Dart and Flutter Form/TextFormField
/// - Clean, extensible, and pub.dev ready
library form_validator_pro;

// Core exports
export 'core/validator.dart';
export 'core/validation_result.dart';
export 'core/regex_constants.dart';

// Global validators
export 'global/required.dart';
export 'global/email.dart';
export 'global/phone.dart';
export 'global/password.dart';
export 'global/length.dart';
export 'global/numeric.dart';
export 'global/url.dart';
export 'global/business_validators.dart';

// Country exports
export 'countries/country.dart';
export 'countries/india/india_validator.dart';
export 'countries/india/pan.dart';
export 'countries/india/gst.dart';
export 'countries/india/aadhaar.dart';
export 'countries/india/ifsc.dart';
export 'countries/india/mobile.dart';
export 'countries/usa/usa_validator.dart';
export 'countries/usa/ssn.dart';
export 'countries/usa/ein.dart';
export 'countries/usa/zip_code.dart';
export 'countries/uk/uk_validator.dart';
export 'countries/uk/nino.dart';
export 'countries/uk/vat.dart';
export 'countries/eu/eu_validator.dart';
export 'countries/eu/vat.dart';
export 'countries/eu/iban.dart';

// Flutter integration (optional - only available when Flutter is present)
export 'flutter/form_extensions.dart';

// Main API class
import 'core/validator.dart' as core;
import 'global/required.dart';
import 'global/email.dart';
import 'global/phone.dart';
import 'global/password.dart';
import 'global/length.dart';
import 'global/numeric.dart';
import 'global/url.dart';
import 'global/business_validators.dart';
import 'countries/india/india_validator.dart';
import 'countries/usa/usa_validator.dart';
import 'countries/uk/uk_validator.dart';
import 'countries/eu/eu_validator.dart';
import 'countries/country.dart';

/// Main API class for creating validators.
///
/// Provides static methods for global validators and country-specific validators.
///
/// Example:
/// ```dart
/// // Global validators
/// Validator.required()
/// Validator.email()
/// Validator.phone()
///
/// // Country-specific validators
/// Validator.india.pan()
/// Validator.india.gst()
///
/// // Chaining
/// Validator.required().and(Validator.email())
/// ```
class Validator {
  /// Private constructor to prevent instantiation.
  Validator._();

  /// India-specific validators.
  static final IndiaValidator india = IndiaValidator.instance;

  /// USA-specific validators.
  static final UsaValidator usa = UsaValidator.instance;

  /// UK-specific validators.
  static final UkValidator uk = UkValidator.instance;

  /// EU-specific validators.
  static final EuValidator eu = EuValidator.instance;

  /// Creates a required field validator.
  ///
  /// [errorMessage] is the custom error message to display on failure.
  ///
  /// Example:
  /// ```dart
  /// Validator.required()
  /// Validator.required('This field cannot be empty')
  /// ```
  static RequiredValidator required([String? errorMessage]) {
    return RequiredValidator(errorMessage);
  }

  /// Creates an email validator.
  ///
  /// [errorMessage] is the custom error message to display on failure.
  ///
  /// Example:
  /// ```dart
  /// Validator.email()
  /// Validator.email('Invalid email format')
  /// ```
  static EmailValidator email([String? errorMessage]) {
    return EmailValidator(errorMessage);
  }

  /// Creates a phone number validator.
  ///
  /// [country] is the ISO country code (e.g., 'IN' for India, 'US' for USA).
  /// [countryCode] is deprecated, use [country] instead.
  /// [allowLandline] allows landline numbers (default: true).
  /// [errorMessage] is the custom error message to display on failure.
  ///
  /// Example:
  /// ```dart
  /// Validator.phone()
  /// Validator.phone(country: 'IN', allowLandline: false)
  /// Validator.phone(country: 'US')
  /// ```
  static PhoneValidator phone({
    String? country,
    String? countryCode,
    bool allowLandline = true,
    String? errorMessage,
  }) {
    return PhoneValidator(
      country: country,
      countryCode: countryCode,
      allowLandline: allowLandline,
      errorMessage: errorMessage,
    );
  }

  /// Creates a tax ID validator for various countries.
  ///
  /// [country] is the ISO country code (e.g., 'IN', 'US', 'UK', 'DE').
  /// [errorMessage] is the custom error message to display on failure.
  ///
  /// Example:
  /// ```dart
  /// Validator.taxId(country: 'IN')  // Validates GST
  /// Validator.taxId(country: 'US')  // Validates EIN
  /// ```
  static TaxIdValidator taxId({required String country, String? errorMessage}) {
    return TaxIdValidator(country: country, errorMessage: errorMessage);
  }

  /// Creates a business ID validator for various countries.
  ///
  /// [country] is the ISO country code (e.g., 'IN', 'US', 'UK').
  /// [errorMessage] is the custom error message to display on failure.
  ///
  /// Example:
  /// ```dart
  /// Validator.businessId(country: 'IN')
  /// Validator.businessId(country: 'US')
  /// ```
  static BusinessIdValidator businessId({
    required String country,
    String? errorMessage,
  }) {
    return BusinessIdValidator(country: country, errorMessage: errorMessage);
  }

  /// Creates a bank account validator for various countries/regions.
  ///
  /// [country] is the ISO country code or region (e.g., 'EU', 'IN', 'US').
  /// [errorMessage] is the custom error message to display on failure.
  ///
  /// Example:
  /// ```dart
  /// Validator.bankAccount(country: 'EU')  // Validates IBAN
  /// Validator.bankAccount(country: 'IN')  // Validates Indian account
  /// ```
  static BankAccountValidator bankAccount({
    required String country,
    String? errorMessage,
  }) {
    return BankAccountValidator(country: country, errorMessage: errorMessage);
  }

  /// Creates a password validator.
  ///
  /// [minLength] is the minimum required length (default: 8).
  /// [uppercase] requires at least one uppercase letter (default: true).
  /// [lowercase] requires at least one lowercase letter (default: true).
  /// [number] requires at least one number (default: true).
  /// [specialChar] requires at least one special character (default: false).
  /// [errorMessage] is the custom error message to display on failure.
  ///
  /// Example:
  /// ```dart
  /// Validator.password()
  /// Validator.password(minLength: 12, specialChar: true)
  /// ```
  static PasswordValidator password({
    int minLength = 8,
    bool uppercase = true,
    bool lowercase = true,
    bool number = true,
    bool specialChar = false,
    String? errorMessage,
  }) {
    return PasswordValidator(
      minLength: minLength,
      uppercase: uppercase,
      lowercase: lowercase,
      number: number,
      specialChar: specialChar,
      errorMessage: errorMessage,
    );
  }

  /// Creates a minimum length validator.
  ///
  /// [minLength] is the minimum required length (inclusive).
  /// [errorMessage] is the custom error message to display on failure.
  ///
  /// Example:
  /// ```dart
  /// Validator.minLength(5)
  /// ```
  static MinLengthValidator minLength(int minLength, [String? errorMessage]) {
    return MinLengthValidator(minLength, errorMessage);
  }

  /// Creates a maximum length validator.
  ///
  /// [maxLength] is the maximum allowed length (inclusive).
  /// [errorMessage] is the custom error message to display on failure.
  ///
  /// Example:
  /// ```dart
  /// Validator.maxLength(100)
  /// ```
  static MaxLengthValidator maxLength(int maxLength, [String? errorMessage]) {
    return MaxLengthValidator(maxLength, errorMessage);
  }

  /// Creates a length validator with both min and max constraints.
  ///
  /// [minLength] is the minimum required length (inclusive).
  /// [maxLength] is the maximum allowed length (inclusive).
  /// [errorMessage] is the custom error message to display on failure.
  ///
  /// Example:
  /// ```dart
  /// Validator.length(minLength: 5, maxLength: 100)
  /// ```
  static LengthValidator length({
    int? minLength,
    int? maxLength,
    String? errorMessage,
  }) {
    return LengthValidator(
      minLength: minLength,
      maxLength: maxLength,
      errorMessage: errorMessage,
    );
  }

  /// Creates a numeric validator.
  ///
  /// [errorMessage] is the custom error message to display on failure.
  ///
  /// Example:
  /// ```dart
  /// Validator.numeric()
  /// ```
  static NumericValidator numeric([String? errorMessage]) {
    return NumericValidator(errorMessage);
  }

  /// Creates a URL validator.
  ///
  /// [errorMessage] is the custom error message to display on failure.
  ///
  /// Example:
  /// ```dart
  /// Validator.url()
  /// ```
  static UrlValidator url([String? errorMessage]) {
    return UrlValidator(errorMessage);
  }
}

/// Instance-based API for creating validators with country context.
///
/// Usage:
/// ```dart
/// final validator = FormValidatorPro(country: Country.india);
/// validator.gst()
/// ```
class FormValidatorPro {
  final Country? _country;

  /// Creates a FormValidatorPro instance.
  ///
  /// [country] is the country context for country-specific validators.
  FormValidatorPro({Country? country}) : _country = country;

  /// Creates a required field validator.
  RequiredValidator required([String? errorMessage]) {
    return RequiredValidator(errorMessage);
  }

  /// Creates an email validator.
  EmailValidator email([String? errorMessage]) {
    return EmailValidator(errorMessage);
  }

  /// Creates a phone number validator.
  PhoneValidator phone({String? countryCode, String? errorMessage}) {
    return PhoneValidator(
      countryCode: countryCode ?? _getCountryCode(),
      errorMessage: errorMessage,
    );
  }

  /// Creates a password validator.
  PasswordValidator password({
    int minLength = 8,
    bool uppercase = true,
    bool lowercase = true,
    bool number = true,
    bool specialChar = false,
    String? errorMessage,
  }) {
    return PasswordValidator(
      minLength: minLength,
      uppercase: uppercase,
      lowercase: lowercase,
      number: number,
      specialChar: specialChar,
      errorMessage: errorMessage,
    );
  }

  /// Creates a minimum length validator.
  MinLengthValidator minLength(int minLength, [String? errorMessage]) {
    return MinLengthValidator(minLength, errorMessage);
  }

  /// Creates a maximum length validator.
  MaxLengthValidator maxLength(int maxLength, [String? errorMessage]) {
    return MaxLengthValidator(maxLength, errorMessage);
  }

  /// Creates a length validator.
  LengthValidator length({
    int? minLength,
    int? maxLength,
    String? errorMessage,
  }) {
    return LengthValidator(
      minLength: minLength,
      maxLength: maxLength,
      errorMessage: errorMessage,
    );
  }

  /// Creates a numeric validator.
  NumericValidator numeric([String? errorMessage]) {
    return NumericValidator(errorMessage);
  }

  /// Creates a URL validator.
  UrlValidator url([String? errorMessage]) {
    return UrlValidator(errorMessage);
  }

  /// Creates an Indian PAN validator.
  ///
  /// Only available when [country] is [Country.india].
  core.Validator<String> pan([String? errorMessage]) {
    if (_country == Country.india) {
      return Validator.india.pan(errorMessage);
    }
    throw UnsupportedError('PAN validator is only available for Country.india');
  }

  /// Creates an Indian GST validator.
  ///
  /// Only available when [country] is [Country.india].
  core.Validator<String> gst([String? errorMessage]) {
    if (_country == Country.india) {
      return Validator.india.gst(errorMessage);
    }
    throw UnsupportedError('GST validator is only available for Country.india');
  }

  /// Creates an Indian Aadhaar validator.
  ///
  /// Only available when [country] is [Country.india].
  core.Validator<String> aadhaar([String? errorMessage]) {
    if (_country == Country.india) {
      return Validator.india.aadhaar(errorMessage);
    }
    throw UnsupportedError(
      'Aadhaar validator is only available for Country.india',
    );
  }

  /// Creates an Indian IFSC validator.
  ///
  /// Only available when [country] is [Country.india].
  core.Validator<String> ifsc([String? errorMessage]) {
    if (_country == Country.india) {
      return Validator.india.ifsc(errorMessage);
    }
    throw UnsupportedError(
      'IFSC validator is only available for Country.india',
    );
  }

  /// Creates an Indian mobile validator.
  ///
  /// Only available when [country] is [Country.india].
  core.Validator<String> mobile([String? errorMessage]) {
    if (_country == Country.india) {
      return Validator.india.mobile(errorMessage);
    }
    throw UnsupportedError(
      'Mobile validator is only available for Country.india',
    );
  }

  /// Gets the country code string from the country enum.
  String? _getCountryCode() {
    switch (_country) {
      case Country.india:
        return 'IN';
      default:
        return null;
    }
  }
}
