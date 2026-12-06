import 'package:evently_app/core/l10n/app_localizations.dart';

class Validators {
  String? nameValidation(String? input, AppLocalizations locale) {
    if (input == null) {
      return locale.invalidInput;
    }
    if (input.isEmpty) {
      return locale.nameRequired;
    }
    if (!RegExp(r"^[A-Za-z]+(?: [A-Za-z]+)*$").hasMatch(input)) {
      return locale.invalidNameFormat;
    }
    return null;
  }

  String? emailValidation(String? input, AppLocalizations locale) {
    if (input == null) {
      return locale.invalidInput;
    }
    if (input.isEmpty) {
      return locale.emailRequired;
    }
    if (!RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$").hasMatch(input)) {
      return locale.invalidEmailFormat;
    }
    return null;
  }

  String? passwordValidation(String? input, AppLocalizations locale) {
    if (input == null) {
      return locale.invalidInput;
    }
    if (input.isEmpty) {
      return locale.passwordRequired;
    }
    if (!RegExp(r"^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d@$!%*?&]{8,}$").hasMatch(input)) {
      return locale.invalidPasswordFormat;
    }
    return null;
  }

  String? confirmPasswordValidation(String? input, String? originalPassword, AppLocalizations locale,) {
    if (input == null) {
      return locale.invalidInput;
    }
    if (input.isEmpty) {
      return locale.confirmPasswordRequired;
    }
    if (input != originalPassword) {
      return locale.passwordsDoNotMatch;
    }
    return null;
  }
}