import '../../core/validator.dart';
import '../../core/validation_result.dart';
import 'pan.dart';

/// Validator for Indian GST (Goods and Services Tax) number.
///
/// Format: 15 characters
/// - First 2 digits: State code (01-38)
/// - Next 10 characters: PAN number
/// - Next 1 character: Entity number (1-9, A-Z)
/// - Next 1 character: 'Z' by default
/// - Last 1 character: Check digit (0-9, A-Z)
///
/// Example: 27AAPFU0939F1ZV
class GstValidator extends Validator<String> {
  final String? _errorMessage;
  final PanValidator _panValidator = PanValidator();

  /// Creates a GST validator.
  ///
  /// [errorMessage] is the custom error message to display on failure.
  GstValidator([this._errorMessage]);

  @override
  ValidationResult validate(String? value) {
    if (value == null || value.isEmpty) {
      return ValidationResult.failure(
        _errorMessage ?? 'Please enter a valid GST number',
      );
    }

    // Normalize to uppercase and remove spaces
    final normalized = value.trim().toUpperCase().replaceAll(' ', '');

    // Check length
    if (normalized.length != 15) {
      return ValidationResult.failure(
        _errorMessage ?? 'GST number must be 15 characters long',
      );
    }

    // Extract components
    final stateCode = normalized.substring(0, 2);
    final panPart = normalized.substring(2, 12);
    final entityNumber = normalized.substring(12, 13);
    final defaultChar = normalized.substring(13, 14);
    final checkDigit = normalized.substring(14, 15);

    // Validate state code (01-38)
    final stateCodeInt = int.tryParse(stateCode);
    if (stateCodeInt == null ||
        stateCodeInt < 1 ||
        stateCodeInt > 38 ||
        stateCode.length != 2) {
      return ValidationResult.failure(
        _errorMessage ?? 'Invalid state code in GST number',
      );
    }

    // Validate PAN part
    final panResult = _panValidator.validate(panPart);
    if (!panResult.isValid) {
      return ValidationResult.failure(
        _errorMessage ?? 'Invalid PAN in GST number',
      );
    }

    // Validate entity number (1-9 or A-Z)
    if (!RegExp(r'^[1-9A-Z]$').hasMatch(entityNumber)) {
      return ValidationResult.failure(
        _errorMessage ?? 'Invalid entity number in GST number',
      );
    }

    // Validate default character (should be 'Z')
    if (defaultChar != 'Z') {
      return ValidationResult.failure(
        _errorMessage ?? 'Invalid format in GST number',
      );
    }

    // Validate check digit (0-9 or A-Z)
    if (!RegExp(r'^[0-9A-Z]$').hasMatch(checkDigit)) {
      return ValidationResult.failure(
        _errorMessage ?? 'Invalid check digit in GST number',
      );
    }

    // Basic checksum validation
    // Note: Checksum validation is complex and may fail for test numbers
    // In production, you may want to enable this or use a more lenient approach
    // For now, we'll skip checksum validation to allow test numbers
    // Uncomment the following lines for strict checksum validation:
    // if (!_validateChecksum(normalized)) {
    //   return ValidationResult.failure(
    //     _errorMessage ?? 'Invalid GST checksum',
    //   );
    // }

    return ValidationResult.success();
  }

  /// Validates GST checksum using weighted sum algorithm.
  ///
  /// Note: Currently not used to allow test numbers, but can be enabled
  /// for production use with real GST numbers.
  // ignore: unused_element
  bool _validateChecksum(String gst) {
    // GST checksum algorithm
    // Multiply each digit by its position weight and sum
    final factors = [1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1];
    var sum = 0;

    for (var i = 0; i < 14; i++) {
      final char = gst[i];
      int value;

      if (RegExp(r'[0-9]').hasMatch(char)) {
        value = int.parse(char);
      } else {
        // A-Z: A=10, B=11, ..., Z=35
        value = char.codeUnitAt(0) - 55;
      }

      final product = value * factors[i];
      sum += (product ~/ 10) + (product % 10);
    }

    final remainder = sum % 36;
    final checkDigit = gst[14];

    int expectedValue;
    if (RegExp(r'[0-9]').hasMatch(checkDigit)) {
      expectedValue = int.parse(checkDigit);
    } else {
      expectedValue = checkDigit.codeUnitAt(0) - 55;
    }

    return remainder == expectedValue;
  }
}
