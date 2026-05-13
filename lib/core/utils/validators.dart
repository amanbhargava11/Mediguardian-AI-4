class Validators {
  static String? email(String? v) {
    if (v == null || v.isEmpty) return 'Email is required';
    final re = RegExp(r'^[\w.-]+@[\w.-]+\.[a-zA-Z]{2,}');
    return re.hasMatch(v) ? null : 'Enter a valid email';
  }

  static String? password(String? v) {
    if (v == null || v.length < 6) return 'Min 6 characters required';
    return null;
  }

  static String? required(String? v, [String field = 'Field']) {
    if (v == null || v.isEmpty) return '\$field is required';
    return null;
  }
}
