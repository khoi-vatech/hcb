import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import '../../core/apis/api_host.dart';
import '../../core/local_storage/local_storage_services.dart';
import '../../core/repos/auth_repo.dart';
import '../../core/repos/test_connection_repo.dart';
import '../../entities/config_entity.dart';
import '../../language/language.dart';
import '../../utils/app_constants.dart';
import '../../utils/app_enum.dart';
import '../../utils/app_helpers.dart';
import '../../utils/app_route.dart';
import '../../utils/app_state.dart';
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
  RxInt settingCountPressed = 2.obs;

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

  void showConfig(BuildContext context) {
    FocusScope.of(context).requestFocus(FocusNode());
    settingCountPressed.value = 2;
    Get.dialog(
      ConfigurationDialog(
        onTestConnection: onTestConnection,
        config: config ?? const ConfigEntity(),
        onSaved: (newConfig) {
          config = newConfig;
          api.domain = newConfig.serverIp ?? ApiHost().domain;
          api.path = newConfig.path ?? ApiHost().path;
          localStorage.saveConfig(newConfig);
          print('~~~~~~~~~ ${api.domain} ~~~~~~~~~~');
          Get.back();
        },
      ),
      barrierDismissible: false,
    );
  }

  Future<void> onTestConnection(String? newServerIp, String? newPath) async {
    EasyLoading.show();
    final response = await testConnectionRepo.testConnection(
      newHost: newServerIp,
      newPath: newPath,
    );
    EasyLoading.dismiss();
    response.fold((l) {
      AppHelpers.showErrorSnackBar(
        title: LanguageKey.testConnection.tr,
        message: !l.message
            ? LanguageKey.messageTestConnectionFail.tr
            : l.message.toString(),
      );
    }, (r) {
      r
          ? AppHelpers.showSuccessSnackBar(
              title: LanguageKey.testConnection.tr,
              message: LanguageKey.messageTestConnectionSussess.tr,
            )
          : AppHelpers.showErrorSnackBar(
              title: LanguageKey.testConnection.tr,
              message: LanguageKey.messageTestConnectionFail.tr,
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
        (l) => AppHelpers.showErrorSnackBar(
              title: LanguageKey.error.tr,
              message: LanguageKey.messageLoginFail.tr,
            ), (r) {
      if (r == null) {
        AppHelpers.showErrorSnackBar(
          title: LanguageKey.error.tr,
          message: LanguageKey.messageLoginFail.tr,
        );
        return;
      }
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
        AppHelpers.showErrorSnackBar(
          title: LanguageKey.error.tr,
          message: LanguageKey.messageCantCheckValidDate.tr,
        );
        return false;
      },
      (r) {
        if (!r) {
          AppHelpers.showErrorSnackBar(
            title: LanguageKey.error.tr,
            message: LanguageKey.messageCheckValidDateFail.tr,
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
