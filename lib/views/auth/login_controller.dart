import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

import 'package:hcb/core/apis/api_host.dart';
import 'package:hcb/core/local_storage/local_storage_services.dart';
import 'package:hcb/core/repos/auth_repo.dart';
import 'package:hcb/entities/config_entity.dart';
import 'package:hcb/utils/app_state.dart';

import '../../core/repos/test_connection_repo.dart';
import '../../language/language.dart';
import '../../utils/app_constants.dart';
import '../../utils/app_enum.dart';
import '../../utils/app_route.dart';
import 'dialogs/configuration_dialog.dart';

class LoginController extends GetxController {
  final TestConnectionRepo testConnectionRepo;
  final AuthRepo authRepo;
  final ApiHost api;
  final LocalStorageServices localStorage;
  final AppState appState;

  String cashierId = '';
  String password = '';
  ConfigEntity? config;

  RxBool isShowPassword = false.obs;

  LoginController({
    required this.testConnectionRepo,
    required this.authRepo,
    required this.api,
    required this.localStorage,
    required this.appState,
  });

  void onCashierIdChanged(String value) {
    cashierId = value;
  }

  void onPasswordChanged(String value) {
    password = value;
  }

  void onShowPassword() => isShowPassword.toggle();

  void showConfig() {
    Get.dialog(
      ConfigurationDialog(
        onTestConnection: onTestConnection,
        config: config ?? const ConfigEntity(),
        onSaved: (newConfig) {
          config = newConfig;
          api.domain = newConfig.serverIp ?? ApiHost().domain;
          localStorage.saveConfig(newConfig);
          Get.back();
        },
      ),
      barrierDismissible: false,
    );
  }

  Future<void> onTestConnection(String? newServerIp) async {
    EasyLoading.show();
    final response = await testConnectionRepo.testConnection(
      newHost: newServerIp,
    );
    EasyLoading.dismiss();
    response.fold((l) {
      Get.snackbar(
        LanguageKey.testConnection.tr,
        !l.message
            ? LanguageKey.messageTestConnectionFail.tr
            : l.message.toString(),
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
    }, (r) {
      Get.snackbar(
        LanguageKey.testConnection.tr,
        r
            ? LanguageKey.messageTestConnectionSussess.tr
            : LanguageKey.messageTestConnectionFail.tr,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: r ? Colors.green : Colors.red,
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
    });
  }

  Future<void> login() async {
    final res = await checkValidDate();
    if (!res) {
      return;
    }
    EasyLoading.show();
    final response = await authRepo.login(
      username: cashierId,
      password: password,
    );
    EasyLoading.dismiss();
    response.fold(
        (l) => Get.snackbar(
              'Login Failed',
              'Username or password is incorrect',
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
            ), (r) {
      appState.currentUser = r;
      Get.offNamed(RoutesName.home);
    });
  }

  Future<bool> checkValidDate() async {
    EasyLoading.show();
    final response = await testConnectionRepo.checkValidDate();
    EasyLoading.dismiss();
    return response.fold(
      (l) {
        Get.snackbar(
          'Error',
          'Cannot check valid date',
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
        return false;
      },
      (r) {
        if (!r) {
          Get.snackbar(
            'Error',
            'Please end the day before login',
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
        return r;
      },
    );
  }

  void onChangeLocaleType(LocaleType type) {
    const locales = {
      LocaleType.english: LocaleConstants.usLocale,
      LocaleType.vietnamese: LocaleConstants.vnLocale,
    };
    Get.updateLocale(locales[type]!);
  }

  @override
  Future<void> onInit() async {
    super.onInit();
    config = await localStorage.getConfig();
  }
}
