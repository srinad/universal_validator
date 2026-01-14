# Universal Validator

[![pub package](https://img.shields.io/pub/v/universal_validator.svg)](https://pub.dev/packages/universal_validator)

A universal, country-aware form validation library for Dart and Flutter. Supports global validators (email, phone, password) and country-specific validators (India-first, scalable to all countries).

## Features

- ✅ **Global Validators**: Email, phone, password, required, length, numeric, URL
- ✅ **Country-Specific Validators**: India (PAN, GST, Aadhaar, IFSC, Mobile)
- ✅ **Pure Dart Support**: Works without Flutter dependencies
- ✅ **Flutter Integration**: Seamless integration with `TextFormField`
- ✅ **Validator Chaining**: Combine validators with `and()` and `or()` operators
- ✅ **Short-Circuit Evaluation**: First failure stops the chain
- ✅ **Custom Error Messages**: Override default error messages
- ✅ **Null-Safe**: Fully null-safe Dart code
- ✅ **Extensible**: Easy to add new countries and validators

## Installation

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  universal_validator: ^1.0.0
```

Then run:

```bash
flutter pub get
# or
dart pub get
```

## Usage

### Basic Usage

```dart
import 'package:universal_validator/universal_validator.dart';

// Email validation
final emailValidator = Validator.email();
final result = emailValidator.validate('test@example.com');
print(result.isValid); // true

// Required field validation
final requiredValidator = Validator.required();
final result2 = requiredValidator.validate('');
print(result2.isValid); // false
print(result2.errorMessage); // "This field is required"
```

### Flutter Form Integration

```dart
import 'package:flutter/material.dart';
import 'package:universal_validator/universal_validator.dart';

class LoginForm extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [
          TextFormField(
            decoration: InputDecoration(labelText: 'Email'),
            validator: Validator.email().toFlutterValidator,
          ),
          TextFormField(
            decoration: InputDecoration(labelText: 'Password'),
            validator: Validator.password().toFlutterValidator,
          ),
        ],
      ),
    );
  }
}
```

### Validator Chaining

Combine multiple validators using `and()` and `or()`:

```dart
// Both validators must pass
final validator = Validator.required()
    .and(Validator.email());

// At least one validator must pass
final validator2 = Validator.email()
    .or(Validator.phone());
```

### Custom Error Messages

```dart
final validator = Validator.email('Please enter a valid email address');
final validator2 = Validator.required('This field cannot be empty');
```

## Global Validators

### Required

```dart
Validator.required()
Validator.required('Custom error message')
```

### Email

```dart
Validator.email()
Validator.email('Invalid email format')
```

### Phone

```dart
// Generic phone validation
Validator.phone()

// Country-specific phone validation
Validator.phone(countryCode: 'IN')
```

### Password

```dart
// Default: minLength=8, uppercase=true, lowercase=true, number=true, specialChar=false
Validator.password()

// Custom requirements
Validator.password(
  minLength: 12,
  uppercase: true,
  lowercase: true,
  number: true,
  specialChar: true,
)
```

### Length

```dart
// Minimum length
Validator.minLength(5)

// Maximum length
Validator.maxLength(100)

// Range
Validator.length(minLength: 5, maxLength: 100)
```

### Numeric

```dart
Validator.numeric()
```

### URL

```dart
Validator.url()
```

## India-Specific Validators

### PAN (Permanent Account Number)

```dart
Validator.india.pan()
Validator.india.pan('Invalid PAN number')

// Example: ABCDE1234F
```

### GST (Goods and Services Tax)

```dart
Validator.india.gst()
Validator.india.gst('Invalid GST number')

// Example: 27AAPFU0939F1ZV
// Format: 2-digit state code + 10-digit PAN + 1 entity + 1 default (Z) + 1 check digit
```

### Aadhaar

```dart
Validator.india.aadhaar()
Validator.india.aadhaar('Invalid Aadhaar number')

// Example: 123456789012 (12 digits, cannot start with 0 or 1)
```

### IFSC (Indian Financial System Code)

```dart
Validator.india.ifsc()
Validator.india.ifsc('Invalid IFSC code')

// Example: HDFC0001234
// Format: 4 letters + 0 + 6 alphanumeric characters
```

### Mobile

```dart
Validator.india.mobile()
Validator.india.mobile('Invalid mobile number')

// Example: 9876543210 (10 digits, starts with 6-9)
// Also accepts: +919876543210 or 919876543210
```

## Instance-Based API

You can also use the instance-based API for country-aware validation:

```dart
final validator = UniversalValidator(country: Country.india);

// These methods automatically use India context
validator.pan()
validator.gst()
validator.aadhaar()
validator.ifsc()
validator.mobile()

// Global validators also available
validator.email()
validator.phone() // Automatically uses India country code
```

## Complete Examples

### Flutter Login Form

```dart
import 'package:flutter/material.dart';
import 'package:universal_validator/universal_validator.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'Email'),
                validator: Validator.required('Email is required')
                    .and(Validator.email('Invalid email'))
                    .toFlutterValidator,
              ),
              SizedBox(height: 16),
              TextFormField(
                decoration: InputDecoration(labelText: 'Password'),
                obscureText: true,
                validator: Validator.password(
                  minLength: 8,
                  specialChar: true,
                ).toFlutterValidator,
              ),
              SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // Form is valid
                  }
                },
                child: Text('Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

### India-Specific Form

```dart
import 'package:flutter/material.dart';
import 'package:universal_validator/universal_validator.dart';

class IndiaForm extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [
          TextFormField(
            decoration: InputDecoration(labelText: 'PAN Number'),
            validator: Validator.india.pan().toFlutterValidator,
          ),
          TextFormField(
            decoration: InputDecoration(labelText: 'GST Number'),
            validator: Validator.india.gst().toFlutterValidator,
          ),
          TextFormField(
            decoration: InputDecoration(labelText: 'Aadhaar Number'),
            validator: Validator.india.aadhaar().toFlutterValidator,
          ),
          TextFormField(
            decoration: InputDecoration(labelText: 'Mobile Number'),
            validator: Validator.india.mobile().toFlutterValidator,
          ),
        ],
      ),
    );
  }
}
```

### Pure Dart Usage

```dart
import 'package:universal_validator/universal_validator.dart';

void main() {
  // Email validation
  final emailResult = Validator.email().validate('user@example.com');
  if (emailResult.isValid) {
    print('Valid email');
  } else {
    print('Error: ${emailResult.errorMessage}');
  }

  // Chained validation
  final validator = Validator.required()
      .and(Validator.email())
      .and(Validator.minLength(5));

  final result = validator.validate('test@example.com');
  print('Validation result: ${result.isValid}');

  // India PAN validation
  final panResult = Validator.india.pan().validate('ABCDE1234F');
  print('PAN valid: ${panResult.isValid}');
}
```

## Validation Rules

### Email
- RFC 5322 compliant format
- Must contain @ symbol
- Must have valid domain

### Password
- Minimum length: 8 (configurable)
- Uppercase letter: required (configurable)
- Lowercase letter: required (configurable)
- Number: required (configurable)
- Special character: optional (configurable)

### India PAN
- Format: 5 letters + 4 digits + 1 letter
- Example: `ABCDE1234F`
- Automatically converts to uppercase

### India GST
- Format: 15 characters
- State code: 01-38 (2 digits)
- PAN: 10 characters (validated)
- Entity number: 1 character (1-9, A-Z)
- Default character: Z
- Check digit: 1 character (0-9, A-Z)
- Example: `27AAPFU0939F1ZV`

### India Aadhaar
- Format: 12 digits
- Cannot start with 0 or 1
- Example: `123456789012`

### India IFSC
- Format: 4 letters + 0 + 6 alphanumeric
- Example: `HDFC0001234`
- Automatically converts to uppercase

### India Mobile
- Format: 10 digits
- Must start with 6, 7, 8, or 9
- Also accepts +91 or 91 prefix
- Example: `9876543210`, `+919876543210`

## Architecture

The package follows a clean architecture pattern:

```
lib/
 ├── universal_validator.dart      # Main export file
 ├── core/                          # Core validation engine
 │   ├── validator.dart            # Base Validator class
 │   ├── validation_result.dart    # ValidationResult class
 │   └── regex_constants.dart      # Regex patterns
 ├── global/                        # Global validators
 │   ├── email.dart
 │   ├── phone.dart
 │   ├── password.dart
 │   ├── required.dart
 │   ├── length.dart
 │   ├── numeric.dart
 │   └── url.dart
 ├── countries/                     # Country-specific validators
 │   ├── country.dart              # Country enum
 │   └── india/
 │       ├── india_validator.dart
 │       ├── pan.dart
 │       ├── gst.dart
 │       ├── aadhaar.dart
 │       ├── ifsc.dart
 │       └── mobile.dart
 └── flutter/                       # Flutter integration
     └── form_extensions.dart      # FormFieldValidator extension
```

## Extending the Package

### Adding a New Country

1. Create a new directory under `lib/countries/`:
   ```dart
   lib/countries/usa/
     ├── usa_validator.dart
     └── ssn.dart  // Example: Social Security Number
   ```

2. Add the country to the enum:
   ```dart
   enum Country {
     india,
     usa,  // Add here
   }
   ```

3. Create validators following the same pattern as India validators.

### Adding a New Global Validator

1. Create a new file in `lib/global/`:
   ```dart
   class CustomValidator extends Validator<String> {
     @override
     ValidationResult validate(String? value) {
       // Your validation logic
     }
   }
   ```

2. Export it in `lib/universal_validator.dart`
3. Add a static method to the `Validator` class

## Testing

Run tests with:

```bash
flutter test
# or
dart test
```

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License.

## Support

For issues, questions, or contributions, please visit the [GitHub repository](https://github.com/yourusername/universal_validator).
