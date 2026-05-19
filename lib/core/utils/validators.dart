class Validators {
  static bool isValidEmail(String email) {
    return RegExp(r'^[\w.-]+@gmail\.com$').hasMatch(email);
  }

  static bool isValidPassword(String password) {
    return password.length >= 6;
  }

  static String? validateEmail(String email) {
    if (email.isEmpty) return 'Email kiriting';
    if (!isValidEmail(email)) return 'Email @gmail.com bilan tugashi kerak';
    return null;
  }

  static String? validatePassword(String password) {
    if (password.isEmpty) return 'Parol kiriting';
    if (!isValidPassword(password)) return 'Parol kamida 6 ta belgi';
    return null;
  }
}