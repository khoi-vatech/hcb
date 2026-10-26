import 'dart:io';
import 'package:path_provider/path_provider.dart';

import '../core/log.dart';

import 'package:permission_handler/permission_handler.dart';

/// Utility class for handling XML special characters.
class XmlUtils {
  XmlUtils._();

  /// Escapes unescaped `&` characters in an XML string so that
  /// [XmlDocument.parse] does not throw.
  ///
  /// A bare `&` is invalid in XML; it must appear as `&amp;`, `&lt;`, `&gt;`,
  /// `&apos;`, `&quot;`, or a numeric reference like `&#123;` / `&#x1F;`.
  /// Some SOAP servers return text content with unescaped `&` characters.
  /// This method replaces only those bare `&` occurrences with `&amp;`.
  static String sanitizeXml(String xml) {
    // Match `&` that is NOT followed by a valid XML entity reference.
    // Valid forms: &amp; &lt; &gt; &apos; &quot; &#digits; &#xHEX;
    return xml.replaceAllMapped(
      RegExp(r'&(?!(amp|lt|gt|apos|quot|#\d+|#x[\da-fA-F]+);)'),
      (match) => '&amp;',
    );
  }

  /// Writes log message to a text file in Android's public Download folder.
  /// It automatically requests the appropriate storage permissions for Android 11+ and older.
  static Future<void> writeLogToFile(String message) async {
    final timestamp = DateTime.now().toString();
    final logMessage =
        "[$timestamp]\n$message\n--------------------------------------------------\n\n";

    bool hasPermission = false;
    
    try {
      if (Platform.isAndroid) {
        // Xin quyền lưu trữ
        if (await Permission.manageExternalStorage.request().isGranted) {
          hasPermission = true;
        } else if (await Permission.storage.request().isGranted) {
          hasPermission = true;
        }
      }
    } catch (e) {
      logger.e("Lỗi khi kiểm tra quyền lưu trữ: $e");
    }

    if (hasPermission) {
      try {
        final downloadDir = Directory('/storage/emulated/0/Download');
        if (await downloadDir.exists()) {
          final file = File('${downloadDir.path}/order_hcb_logs.txt');
          await file.writeAsString(
            logMessage,
            mode: FileMode.append,
            flush: true,
          );
          logger.d("ĐÃ LƯU LOG VÀO THƯ MỤC DOWNLOAD: ${file.path}");
          return;
        }
      } catch (e) {
        logger.e("Lỗi khi ghi vào thư mục Download: $e");
      }
    } else {
      logger.w("Người dùng từ chối cấp quyền ghi bộ nhớ công cộng. Đang lưu dự phòng vào thư mục riêng của ứng dụng.");
    }

    // Cơ chế dự phòng (Fallback) nếu không xin được quyền
    try {
      final externalDir = await getExternalStorageDirectory();
      if (externalDir != null) {
        final file = File('${externalDir.path}/order_logs.txt');
        await file.writeAsString(
          "$logMessage[Cảnh báo: Không thể lưu vào Download do thiếu quyền truy cập chung]\n--------------------------------------------------\n\n",
          mode: FileMode.append,
          flush: true,
        );
        logger.d("ĐÃ LƯU LOG DỰ PHÒNG: ${file.path}");
      }
    } catch (e) {
      logger.e("Không thể ghi log dự phòng: $e");
    }
  }
}
