class AppValidation {
  AppValidation._();

  static String? validateText(String? text) {
    return text==null || text.isEmpty ? 'This field is required' : null;
  }
}
