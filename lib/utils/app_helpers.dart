import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hcb/language/language.dart';

class AppHelpers {
  AppHelpers._();
  static Future<void> showErrorSnackBar({
    String? title,
    String? message,
  }) async {
    if (!Get.isSnackbarOpen) {
      Get.snackbar(
        title ?? '',
        message ?? '',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        boxShadows: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 2,
            offset: const Offset(0, 2),
            spreadRadius: 2,
          ),
        ],
      );
    }
  }

  static Future<void> showWarningSnackBar({
    String? title,
    String? message,
  }) async {
    if (!Get.isSnackbarOpen) {
      Get.snackbar(
        title ?? '',
        message ?? '',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.yellow,
        colorText: Colors.black,
        margin: const EdgeInsets.all(16),
        boxShadows: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 2,
            offset: const Offset(0, 2),
            spreadRadius: 2,
          ),
        ],
      );
    }
  }

  static Future<void> showSuccessSnackBar({
    String? title,
    String? message,
  }) async {
    if (!Get.isSnackbarOpen) {
      Get.snackbar(
        title ?? '',
        message ?? '',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        boxShadows: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 2,
            offset: const Offset(0, 2),
            spreadRadius: 2,
          ),
        ],
      );
    }
  }

  static Future<bool> showConfirmDialog({
    String? title,
    Widget? icon,
    required Widget content,
    EdgeInsetsGeometry? contentPadding,
    EdgeInsetsGeometry? iconPadding,
    EdgeInsetsGeometry? actionsPadding,
    EdgeInsets? insetPadding,
  }) async {
    return await Get.dialog(
      PopScope(
        canPop: false,
        child: AlertDialog(
          iconPadding: iconPadding ?? const EdgeInsets.all(16),
          insetPadding:
              insetPadding ?? const EdgeInsets.symmetric(horizontal: 8),
          actionsPadding: actionsPadding ??
              const EdgeInsets.all(8).copyWith(right: 16, bottom: 16),
          contentPadding: contentPadding ??
              const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
          title: title != null ? Text(title) : null,
          icon: icon,
          content: content,
          actions: [
            FilledButton(
              onPressed: () => Get.back(result: true),
              child: Text(LanguageKey.yes.tr),
            ),
            FilledButton(
              onPressed: () => Get.back(result: false),
              child: Text(LanguageKey.no.tr),
            ),
          ],
        ),
      ),
      barrierDismissible: false,
    );
  }
}
