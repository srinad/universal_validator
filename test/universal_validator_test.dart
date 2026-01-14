import 'package:form_validator_pro/form_validator_pro.dart';
import 'package:test/test.dart';

void main() {
  group('Email Validator', () {
    test('validates correct email addresses', () {
      final validator = Validator.email();
      expect(validator.validate('test@example.com').isValid, isTrue);
      expect(validator.validate('user.name@domain.co.uk').isValid, isTrue);
      expect(validator.validate('user+tag@example.com').isValid, isTrue);
    });

    test('rejects invalid email addresses', () {
      final validator = Validator.email();
      expect(validator.validate('invalid').isValid, isFalse);
      expect(validator.validate('invalid@').isValid, isFalse);
      expect(validator.validate('@example.com').isValid, isFalse);
      expect(validator.validate('invalid@.com').isValid, isFalse);
    });

    test('rejects null or empty emails', () {
      final validator = Validator.email();
      expect(validator.validate(null).isValid, isFalse);
      expect(validator.validate('').isValid, isFalse);
    });

    test('uses custom error message', () {
      final validator = Validator.email('Custom error');
      expect(validator.validate('invalid').errorMessage, 'Custom error');
    });
  });

  group('Required Validator', () {
    test('validates non-empty strings', () {
      final validator = Validator.required();
      expect(validator.validate('test').isValid, isTrue);
      expect(validator.validate('  test  ').isValid, isTrue);
    });

    test('rejects null or empty strings', () {
      final validator = Validator.required();
      expect(validator.validate(null).isValid, isFalse);
      expect(validator.validate('').isValid, isFalse);
      expect(validator.validate('   ').isValid, isFalse);
    });

    test('uses custom error message', () {
      final validator = Validator.required('Custom required error');
      expect(validator.validate(null).errorMessage, 'Custom required error');
    });
  });

  group('Password Validator', () {
    test('validates strong passwords', () {
      final validator = Validator.password();
      expect(validator.validate('Password123').isValid, isTrue);
      expect(validator.validate('MyP@ssw0rd').isValid, isTrue);
    });

    test('rejects weak passwords', () {
      final validator = Validator.password();
      expect(validator.validate('short').isValid, isFalse);
      expect(validator.validate('nouppercase123').isValid, isFalse);
      expect(validator.validate('NOLOWERCASE123').isValid, isFalse);
      expect(validator.validate('NoNumbers').isValid, isFalse);
    });

    test('validates with custom requirements', () {
      final validator = Validator.password(minLength: 12, specialChar: true);
      expect(validator.validate('MyP@ssw0rd12').isValid, isTrue);
      expect(validator.validate('Password123').isValid, isFalse);
    });
  });

  group('India PAN Validator', () {
    test('validates correct PAN numbers', () {
      final validator = Validator.india.pan();
      expect(validator.validate('ABCDE1234F').isValid, isTrue);
      expect(validator.validate('abcde1234f').isValid, isTrue); // lowercase
      expect(validator.validate('ABCDE 1234 F').isValid, isTrue); // with spaces
    });

    test('rejects invalid PAN numbers', () {
      final validator = Validator.india.pan();
      expect(validator.validate('ABCD1234F').isValid, isFalse); // wrong length
      expect(
        validator.validate('ABCDE12345').isValid,
        isFalse,
      ); // no last letter
      expect(validator.validate('12345ABCDE').isValid, isFalse); // wrong format
    });

    test('uses custom error message', () {
      final validator = Validator.india.pan('Invalid PAN');
      expect(validator.validate('invalid').errorMessage, 'Invalid PAN');
    });
  });

  group('India GST Validator', () {
    test('validates correct GST numbers', () {
      final validator = Validator.india.gst();
      // Example GST: 27AAPFU0939F1ZV (Maharashtra, PAN: AAPFU0939F)
      expect(validator.validate('27AAPFU0939F1ZV').isValid, isTrue);
      expect(validator.validate('29AABCU9603R1ZX').isValid, isTrue);
    });

    test('rejects invalid GST numbers', () {
      final validator = Validator.india.gst();
      expect(
        validator.validate('27AAPFU0939F1Z').isValid,
        isFalse,
      ); // wrong length
      expect(
        validator.validate('99AAPFU0939F1ZV').isValid,
        isFalse,
      ); // invalid state
      expect(
        validator.validate('27INVALID1231ZV').isValid,
        isFalse,
      ); // invalid PAN
    });

    test('validates state code range', () {
      final validator = Validator.india.gst();
      expect(validator.validate('01AAPFU0939F1ZV').isValid, isTrue); // state 01
      expect(validator.validate('38AAPFU0939F1ZV').isValid, isTrue); // state 38
      expect(
        validator.validate('00AAPFU0939F1ZV').isValid,
        isFalse,
      ); // state 00
      expect(
        validator.validate('39AAPFU0939F1ZV').isValid,
        isFalse,
      ); // state 39
    });

    test('uses custom error message', () {
      final validator = Validator.india.gst('Invalid GST');
      expect(validator.validate('invalid').errorMessage, 'Invalid GST');
    });
  });

  group('India Aadhaar Validator', () {
    test('validates correct Aadhaar numbers', () {
      final validator = Validator.india.aadhaar();
      expect(validator.validate('123456789012').isValid, isTrue);
      expect(validator.validate('987654321098').isValid, isTrue);
    });

    test('rejects invalid Aadhaar numbers', () {
      final validator = Validator.india.aadhaar();
      expect(validator.validate('12345678901').isValid, isFalse); // 11 digits
      expect(validator.validate('1234567890123').isValid, isFalse); // 13 digits
      expect(
        validator.validate('012345678901').isValid,
        isFalse,
      ); // starts with 0
      // Note: Aadhaar can start with 1, so '112345678901' would be valid format-wise
      // but may fail other business rules. For now, we only check format.
    });

    test('handles formatted Aadhaar numbers', () {
      final validator = Validator.india.aadhaar();
      expect(validator.validate('1234 5678 9012').isValid, isTrue);
      expect(validator.validate('1234-5678-9012').isValid, isTrue);
    });
  });

  group('India IFSC Validator', () {
    test('validates correct IFSC codes', () {
      final validator = Validator.india.ifsc();
      expect(validator.validate('HDFC0001234').isValid, isTrue);
      expect(validator.validate('SBIN0001234').isValid, isTrue);
      expect(validator.validate('hdfc0001234').isValid, isTrue); // lowercase
    });

    test('rejects invalid IFSC codes', () {
      final validator = Validator.india.ifsc();
      expect(validator.validate('HDFC001234').isValid, isFalse); // wrong length
      expect(validator.validate('HDFC000123').isValid, isFalse); // wrong length
      expect(validator.validate('1234HDFC00').isValid, isFalse); // wrong format
    });
  });

  group('India Mobile Validator', () {
    test('validates correct mobile numbers', () {
      final validator = Validator.india.mobile();
      expect(validator.validate('9876543210').isValid, isTrue);
      expect(validator.validate('9123456789').isValid, isTrue);
      expect(validator.validate('+919876543210').isValid, isTrue);
      expect(validator.validate('919876543210').isValid, isTrue);
    });

    test('rejects invalid mobile numbers', () {
      final validator = Validator.india.mobile();
      expect(
        validator.validate('1234567890').isValid,
        isFalse,
      ); // starts with 1
      expect(
        validator.validate('5123456789').isValid,
        isFalse,
      ); // starts with 5
      expect(validator.validate('987654321').isValid, isFalse); // 9 digits
    });
  });

  group('Length Validators', () {
    test('minLength validates correctly', () {
      final validator = Validator.minLength(5);
      expect(validator.validate('12345').isValid, isTrue);
      expect(validator.validate('123456').isValid, isTrue);
      expect(validator.validate('1234').isValid, isFalse);
    });

    test('maxLength validates correctly', () {
      final validator = Validator.maxLength(5);
      expect(validator.validate('12345').isValid, isTrue);
      expect(validator.validate('1234').isValid, isTrue);
      expect(validator.validate('123456').isValid, isFalse);
    });

    test('length range validates correctly', () {
      final validator = Validator.length(minLength: 5, maxLength: 10);
      expect(validator.validate('12345').isValid, isTrue);
      expect(validator.validate('1234567890').isValid, isTrue);
      expect(validator.validate('1234').isValid, isFalse);
      expect(validator.validate('12345678901').isValid, isFalse);
    });
  });

  group('Numeric Validator', () {
    test('validates numeric strings', () {
      final validator = Validator.numeric();
      expect(validator.validate('123').isValid, isTrue);
      expect(validator.validate('0').isValid, isTrue);
      expect(validator.validate('999999').isValid, isTrue);
    });

    test('rejects non-numeric strings', () {
      final validator = Validator.numeric();
      expect(validator.validate('abc').isValid, isFalse);
      expect(validator.validate('12abc').isValid, isFalse);
      expect(validator.validate('12.34').isValid, isFalse);
    });
  });

  group('URL Validator', () {
    test('validates correct URLs', () {
      final validator = Validator.url();
      expect(validator.validate('https://example.com').isValid, isTrue);
      expect(validator.validate('http://www.example.com').isValid, isTrue);
      expect(validator.validate('https://example.com/path').isValid, isTrue);
    });

    test('rejects invalid URLs', () {
      final validator = Validator.url();
      expect(validator.validate('not-a-url').isValid, isFalse);
      expect(validator.validate('example.com').isValid, isFalse);
    });
  });

  group('Phone Validator', () {
    test('validates generic phone numbers', () {
      final validator = Validator.phone();
      expect(validator.validate('1234567890').isValid, isTrue);
      expect(validator.validate('+1234567890123').isValid, isTrue);
    });

    test('validates Indian phone numbers with country code', () {
      final validator = Validator.phone(countryCode: 'IN');
      expect(validator.validate('9876543210').isValid, isTrue);
      expect(validator.validate('+919876543210').isValid, isTrue);
    });
  });

  group('Validator Chaining', () {
    test('AND chaining - both must pass', () {
      final validator = Validator.required().and(Validator.email());
      expect(validator.validate('test@example.com').isValid, isTrue);
      expect(validator.validate('').isValid, isFalse); // fails required
      expect(validator.validate('invalid').isValid, isFalse); // fails email
    });

    test('AND chaining short-circuits on first failure', () {
      final validator = Validator.required(
        'Required error',
      ).and(Validator.email('Email error'));
      final result = validator.validate('');
      expect(result.isValid, isFalse);
      expect(result.errorMessage, 'Required error'); // first error
    });

    test('OR chaining - at least one must pass', () {
      final validator = Validator.email().or(Validator.phone());
      expect(validator.validate('test@example.com').isValid, isTrue);
      expect(validator.validate('1234567890').isValid, isTrue);
      expect(validator.validate('invalid').isValid, isFalse);
    });

    test('OR chaining short-circuits on first success', () {
      final validator = Validator.email(
        'Email error',
      ).or(Validator.phone(errorMessage: 'Phone error'));
      final result = validator.validate('test@example.com');
      expect(result.isValid, isTrue); // first validator passes
    });
  });

  group('FormValidatorPro Instance API', () {
    test('creates validators with country context', () {
      final validator = FormValidatorPro(country: Country.india);
      expect(validator.pan().validate('ABCDE1234F').isValid, isTrue);
      expect(validator.gst().validate('27AAPFU0939F1ZV').isValid, isTrue);
    });

    test('throws error for unsupported country validators', () {
      final validator = FormValidatorPro();
      expect(() => validator.pan(), throwsA(isA<UnsupportedError>()));
      expect(() => validator.gst(), throwsA(isA<UnsupportedError>()));
    });
  });
}
