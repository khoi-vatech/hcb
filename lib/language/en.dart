import 'package:hcb/language/language.dart';

class EnglishLanguage {
  Map<String, String> generateLanguage() {
    return {
      LanguageKey.login: 'Login',
      LanguageKey.exit: 'Exit',
      LanguageKey.available: 'Available',
      LanguageKey.reserved: 'Reserved',
      LanguageKey.temporaryCalculated: 'Temporary Calculated',
      LanguageKey.unknown: 'Unknown',
      LanguageKey.configuration: 'Configuration',
      LanguageKey.changeLanguage: 'Change Language',
      LanguageKey.testConnection: 'Test Connection',
      LanguageKey.save: 'Save',
      LanguageKey.close: 'Close',

      // Error
      LanguageKey.error: 'Error',

      // Message
      LanguageKey.messageTestConnectionFail: 'Test connection fail',
      LanguageKey.messageTestConnectionSussess: 'Test connection sussess',
    };
  }
}
