import 'package:get/get.dart';
import 'package:hcb/language/en.dart';
import 'package:hcb/language/vi.dart';

class LanguageKey {
  static const String login = 'login';
  static const String exit = 'exit';
  static const String available = 'available';
  static const String reserved = 'reserved';
  static const String temporaryCalculated = 'temporary_calculated';
  static const String unknown = 'unknown';
  static const String configuration = 'configuration';
  static const String changeLanguage = 'change_language';
  static const String testConnection = 'test_connection';
  static const String save = 'save';
  static const String close = 'close';

  // Error
  static const String error = 'error';

  // Message
  static const String messageTestConnectionFail = 'message_test_connection_fail';
  static const String messageTestConnectionSussess =
      'message_test_connection_sussess';
}

class Language extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en': EnglishLanguage().generateLanguage(),
        'vi': ViLanguage().generateLanguage(),
      };
}
