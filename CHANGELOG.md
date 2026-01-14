# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.1.0] - 2025-01-XX

### Added
- **USA Validators**: SSN, EIN, ZIP code validation
- **UK Validators**: NINO, VAT validation
- **EU Validators**: VAT (with country code), IBAN validation
- **Global Business Validators**: taxId, businessId, bankAccount for multiple countries
- **Enhanced Phone Validator**: Country-aware validation with `allowLandline` option
  - Supports: IN, US, UK, and major EU countries (DE, FR, IT, ES, NL, BE, AT, CH, SE, NO, DK, FI, PL, PT)

### API Changes
- `Validator.phone()` now accepts `country` parameter (deprecates `countryCode`)
- Added `allowLandline` parameter to phone validator
- New static methods: `Validator.taxId()`, `Validator.businessId()`, `Validator.bankAccount()`
- New country validators: `Validator.usa.*`, `Validator.uk.*`, `Validator.eu.*`

## [1.0.0] - 2025-01-XX

### Added
- Initial release of Form Validator Pro
- Renamed from universal_validator to form_validator_pro
- Core validation engine with `Validator<T>` base class
- `ValidationResult` class for validation outcomes
- Validator chaining with `and()` and `or()` operators
- Short-circuit evaluation support
- Flutter integration via `toFlutterValidator` extension

### Global Validators
- `required()` - Validates non-empty fields
- `email()` - RFC 5322 compliant email validation
- `phone()` - Phone number validation with country code support
- `password()` - Configurable password strength validation
- `minLength()` - Minimum length validation
- `maxLength()` - Maximum length validation
- `length()` - Length range validation
- `numeric()` - Numeric string validation
- `url()` - URL format validation

### India-Specific Validators
- `pan()` - PAN (Permanent Account Number) validation
- `gst()` - GST (Goods and Services Tax) validation
- `aadhaar()` - Aadhaar number validation
- `ifsc()` - IFSC (Indian Financial System Code) validation
- `mobile()` - Indian mobile number validation

### Documentation
- Comprehensive README with usage examples
- API documentation with code comments
- Example file demonstrating all validators

### Added
- Core validation engine with `Validator<T>` base class
- `ValidationResult` class for validation outcomes
- Validator chaining with `and()` and `or()` operators
- Short-circuit evaluation support
- Flutter integration via `toFlutterValidator` extension

### Global Validators
- `required()` - Validates non-empty fields
- `email()` - RFC 5322 compliant email validation
- `phone()` - Phone number validation with country code support
- `password()` - Configurable password strength validation
- `minLength()` - Minimum length validation
- `maxLength()` - Maximum length validation
- `length()` - Length range validation
- `numeric()` - Numeric string validation
- `url()` - URL format validation

### India-Specific Validators
- `pan()` - PAN (Permanent Account Number) validation
- `gst()` - GST (Goods and Services Tax) validation
- `aadhaar()` - Aadhaar number validation
- `ifsc()` - IFSC (Indian Financial System Code) validation
- `mobile()` - Indian mobile number validation

### Documentation
- Comprehensive README with usage examples
- API documentation with code comments
- Example file demonstrating all validators
