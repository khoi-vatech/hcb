import 'package:hcb/language/language.dart';

class ViLanguage {
  Map<String, String> generateLanguage() {
    return {
      LanguageKey.login: 'Đăng nhập',
      LanguageKey.exit: 'Thoát',
      LanguageKey.available: 'Còn trống',
      LanguageKey.reserved: 'Đã đặt',
      LanguageKey.temporaryCalculated: 'Tạm tính',
      LanguageKey.unknown: 'Không xác định',
      LanguageKey.configuration: 'Cấu hình',
      LanguageKey.changeLanguage: 'Thay đổi ngôn ngữ',
      LanguageKey.testConnection: 'Kiểm tra kết nối',
      LanguageKey.save: 'Lưu',
      LanguageKey.close: 'Đóng',

      // Error
      LanguageKey.error: 'Lỗi',

      // Message
      LanguageKey.messageTestConnectionFail: 'Kiểm tra kết nối thất bại',
      LanguageKey.messageTestConnectionSussess: 'Kiểm tra kết nối thành công',
    };
  }
}
