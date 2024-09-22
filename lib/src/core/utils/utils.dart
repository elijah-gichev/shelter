mixin Utils {
  static String normalizePhone(String phone) {
    return phone.replaceAll(RegExp(r'\D'), '');
  }
}
