class Validators {
  Validators._();

  static String? required(String? value, String field) =>
      value == null || value.trim().isEmpty ? '$field is required' : null;

  static String? fullName(String? value) {
    final empty = required(value, 'Full name');
    if (empty != null) return empty;
    return value!.trim().length < 3 ? 'Enter at least 3 characters' : null;
  }

  static String? studentCode(String? value) {
    final empty = required(value, 'Student ID');
    if (empty != null) return empty;
    final valid = RegExp(r'^STU\d{3,}$', caseSensitive: false);
    return valid.hasMatch(value!.trim()) ? null : 'Use a format like STU007';
  }

  static String? email(String? value) {
    final empty = required(value, 'Email');
    if (empty != null) return empty;
    final valid = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    return valid.hasMatch(value!.trim()) ? null : 'Enter a valid email address';
  }

  static String? phone(String? value) {
    final empty = required(value, 'Phone');
    if (empty != null) return empty;
    final digits = value!.replaceAll(' ', '');
    return RegExp(r'^0\d{8,9}$').hasMatch(digits)
        ? null
        : 'Enter 9 or 10 digits starting with 0';
  }
}