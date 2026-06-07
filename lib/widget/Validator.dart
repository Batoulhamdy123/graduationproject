class ValidationHelper {
  // 1. Validation للاسم
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your name';
    }
    if (value.length < 3) {
      return 'Name must be at least 3 characters';
    }
    return null;
  }

  // 2. Validation للإيميل (باستخدام Regex للتأكد من الصيغة)
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  // 3. Validation للباسورد
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    // اختياري: ممكن تضيفي شرط لوجود أرقام أو حروف كبيرة
    return null;
  }

  static String? validateDate(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }

    // 📅 RegEx مرن جداً: بيتأكد إن المستخدم دخل رقمين للشهر، بعدين علامة /، بعدين 4 أرقام للسنة
    final RegExp dateRegex = RegExp(r'^[0-9]{2}/[0-9]{4}$');

    if (!dateRegex.hasMatch(value)) {
      return 'Please enter a valid date (MM/YYYY)';
    }

    return null; // كلو تمام يابو الصحاب مفيش إيرور
  }
}
