import 'package:universal_validator/universal_validator.dart';

void main() {
  print('=== Universal Validator Examples ===\n');

  // Email validation
  print('1. Email Validation:');
  final emailValidator = Validator.email();
  print('  test@example.com: ${emailValidator.validate('test@example.com').isValid}');
  print('  invalid: ${emailValidator.validate('invalid').isValid}');
  print('  Error: ${emailValidator.validate('invalid').errorMessage}\n');

  // Required validation
  print('2. Required Validation:');
  final requiredValidator = Validator.required();
  print('  "test": ${requiredValidator.validate('test').isValid}');
  print('  "": ${requiredValidator.validate('').isValid}');
  print('  Error: ${requiredValidator.validate('').errorMessage}\n');

  // Password validation
  print('3. Password Validation:');
  final passwordValidator = Validator.password();
  print('  "Password123": ${passwordValidator.validate('Password123').isValid}');
  print('  "weak": ${passwordValidator.validate('weak').isValid}');
  print('  Error: ${passwordValidator.validate('weak').errorMessage}\n');

  // India PAN validation
  print('4. India PAN Validation:');
  final panValidator = Validator.india.pan();
  print('  "ABCDE1234F": ${panValidator.validate('ABCDE1234F').isValid}');
  print('  "abcde1234f": ${panValidator.validate('abcde1234f').isValid}'); // lowercase
  print('  "INVALID": ${panValidator.validate('INVALID').isValid}');
  print('  Error: ${panValidator.validate('INVALID').errorMessage}\n');

  // India GST validation
  print('5. India GST Validation:');
  final gstValidator = Validator.india.gst();
  print('  "27AAPFU0939F1ZV": ${gstValidator.validate('27AAPFU0939F1ZV').isValid}');
  print('  "INVALID": ${gstValidator.validate('INVALID').isValid}');
  print('  Error: ${gstValidator.validate('INVALID').errorMessage}\n');

  // India Aadhaar validation
  print('6. India Aadhaar Validation:');
  final aadhaarValidator = Validator.india.aadhaar();
  print('  "123456789012": ${aadhaarValidator.validate('123456789012').isValid}');
  print('  "012345678901": ${aadhaarValidator.validate('012345678901').isValid}'); // starts with 0
  print('  Error: ${aadhaarValidator.validate('012345678901').errorMessage}\n');

  // India IFSC validation
  print('7. India IFSC Validation:');
  final ifscValidator = Validator.india.ifsc();
  print('  "HDFC0001234": ${ifscValidator.validate('HDFC0001234').isValid}');
  print('  "hdfc0001234": ${ifscValidator.validate('hdfc0001234').isValid}'); // lowercase
  print('  "INVALID": ${ifscValidator.validate('INVALID').isValid}\n');

  // India Mobile validation
  print('8. India Mobile Validation:');
  final mobileValidator = Validator.india.mobile();
  print('  "9876543210": ${mobileValidator.validate('9876543210').isValid}');
  print('  "+919876543210": ${mobileValidator.validate('+919876543210').isValid}');
  print('  "1234567890": ${mobileValidator.validate('1234567890').isValid}'); // starts with 1
  print('  Error: ${mobileValidator.validate('1234567890').errorMessage}\n');

  // Validator chaining
  print('9. Validator Chaining (AND):');
  final chainedValidator = Validator.required()
      .and(Validator.email());
  print('  "test@example.com": ${chainedValidator.validate('test@example.com').isValid}');
  print('  "": ${chainedValidator.validate('').isValid}');
  print('  Error: ${chainedValidator.validate('').errorMessage}\n');

  // Length validation
  print('10. Length Validation:');
  final lengthValidator = Validator.length(minLength: 5, maxLength: 10);
  print('  "12345": ${lengthValidator.validate('12345').isValid}');
  print('  "123": ${lengthValidator.validate('123').isValid}');
  print('  "12345678901": ${lengthValidator.validate('12345678901').isValid}');
  print('  Error (short): ${lengthValidator.validate('123').errorMessage}');
  print('  Error (long): ${lengthValidator.validate('12345678901').errorMessage}\n');

  // UniversalValidator instance API
  print('11. UniversalValidator Instance API:');
  final universalValidator = UniversalValidator(country: Country.india);
  print('  PAN: ${universalValidator.pan().validate('ABCDE1234F').isValid}');
  print('  GST: ${universalValidator.gst().validate('27AAPFU0939F1ZV').isValid}');
  print('  Email: ${universalValidator.email().validate('test@example.com').isValid}\n');

  print('=== Examples Complete ===');
}
