class AppValidators {
  ///  Phone Validation
  static String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Phone number required";
    }

    if (value.trim().length != 10) {
      return "Enter valid 10-digit phone number";
    }

    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
      return "Only digits allowed";
    }

    return null;
  }

  ///  Password Validation
  static String? validatePassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Password required";
    }

    if (value.length < 6) {
      return "Password must be at least 6 characters";
    }

    return null;
  }

  /// Confirm Password Validation
  static String? validateConfirmPassword(
    String? value,
    String password,
  ) {
    if (value == null || value.isEmpty) {
      return "Confirm password required";
    }

    if (value != password) {
      return "Passwords do not match";
    }

    return null;
  }
}