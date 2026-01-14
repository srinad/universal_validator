import '../../core/validator.dart';
import 'pan.dart';
import 'gst.dart';
import 'aadhaar.dart';
import 'ifsc.dart';
import 'mobile.dart';

/// Provides access to India-specific validators.
///
/// Usage:
/// ```dart
/// Validator.india.pan()
/// Validator.india.gst()
/// ```
class IndiaValidator {
  /// Private constructor to prevent instantiation.
  IndiaValidator._();

  /// Singleton instance of IndiaValidator.
  static final IndiaValidator instance = IndiaValidator._();

  /// Validates Indian PAN (Permanent Account Number).
  ///
  /// [errorMessage] is the custom error message to display on failure.
  Validator<String> pan([String? errorMessage]) {
    return PanValidator(errorMessage);
  }

  /// Validates Indian GST (Goods and Services Tax) number.
  ///
  /// [errorMessage] is the custom error message to display on failure.
  Validator<String> gst([String? errorMessage]) {
    return GstValidator(errorMessage);
  }

  /// Validates Indian Aadhaar number.
  ///
  /// [errorMessage] is the custom error message to display on failure.
  Validator<String> aadhaar([String? errorMessage]) {
    return AadhaarValidator(errorMessage);
  }

  /// Validates Indian IFSC (Indian Financial System Code).
  ///
  /// [errorMessage] is the custom error message to display on failure.
  Validator<String> ifsc([String? errorMessage]) {
    return IfscValidator(errorMessage);
  }

  /// Validates Indian mobile number.
  ///
  /// [errorMessage] is the custom error message to display on failure.
  Validator<String> mobile([String? errorMessage]) {
    return IndianMobileValidator(errorMessage);
  }
}
