class Validators {
  static bool isValidPassword(String password) {
    final regex = RegExp(
        r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[@$!%*?&]).{6,}$');
    return regex.hasMatch(password);
  }
}