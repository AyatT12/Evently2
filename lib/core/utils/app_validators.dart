import 'package:evently2/l10n/app_localizations.dart';

class AppValidators {
  AppValidators._();

  static final RegExp _emailRegex = RegExp(
    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
  );

  static final RegExp _passwordRegex = RegExp(
    r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#$&*~]).{8,}$',
  );

  static String? name(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) return l10n.pleaseEnterName;
    return null;
  }

  static String? email(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) return l10n.pleaseEnterEmail;
    if (!_emailRegex.hasMatch(value.trim())) return l10n.pleaseEnterValidEmail;
    return null;
  }

  static String? password(String? value, AppLocalizations l10n) {
    if (value == null || value.isEmpty) return l10n.pleaseEnterPassword;
    if (!_passwordRegex.hasMatch(value)) return l10n.passwordTooWeak;
    return null;
  }

  static String? confirmPassword(
    String? value,
    String password,
    AppLocalizations l10n,
  ) {
    if (value == null || value.isEmpty) return l10n.pleaseEnterPassword;
    if (value != password) return l10n.passwordsDoNotMatch;
    return null;
  }

  static String? required(String? value, String message) {
    if (value == null || value.trim().isEmpty) return message;
    return null;
  }
}
