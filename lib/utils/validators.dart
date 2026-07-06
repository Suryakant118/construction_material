class Validators {
  /// Check Empty
  static String? requiredField(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return "$fieldName is required";
    }
    return null;
  }

  /// Check Number
  static String? positiveNumber(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return "$fieldName is required";
    }

    final number = double.tryParse(value);

    if (number == null) {
      return "Enter a valid number";
    }

    if (number <= 0) {
      return "$fieldName must be greater than zero";
    }

    return null;
  }

  /// Feet Inch Validation
  static String? inchValidation(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }

    final inch = int.tryParse(value);

    if (inch == null) {
      return "Invalid inch";
    }

    if (inch < 0 || inch > 11) {
      return "Inch must be between 0 and 11";
    }

    return null;
  }
}