import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:order/core/log.dart';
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
import 'dialogs/config_password_dialog.dart';
import 'dialogs/configuration_dialog.dart';

class LoginController extends GetxController {
  final TestConnectionRepo testConnectionRepo;
  final AuthRepo authRepo;
  final ApiHost api;
  final LocalStorageServices localStorage;
  final AppState appState;

  Rx<String> cashierId = ''.obs;
  Rx<String> password = ''.obs;
  Rxn<ConfigEntity> config = Rxn<ConfigEntity>();

  RxBool isShowPassword = false.obs;

  LoginController({
    required this.testConnectionRepo,
    required this.authRepo,
    required this.api,
    required this.localStorage,
    required this.appState,
  });

  void onCashierIdChanged(String value) {
    cashierId.value = value;
  }

  void onPasswordChanged(String value) {
    password.value = value;
  }

  void onShowPassword() => isShowPassword.toggle();

  Future<void> showConfig(BuildContext context) async {
    FocusScope.of(context).requestFocus(FocusNode());
    final isShowConfig = await Get.dialog(
      ConfirmPasswordDialog(title: LanguageKey.passwordConfirm.tr),
      barrierDismissible: false,
    );
    if (isShowConfig == true) {
      Get.dialog(
        ConfigurationDialog(
          onTestConnection: onTestConnection,
          config: config.value ?? const ConfigEntity(),
          onSaved: (newConfig) {
            config.value = newConfig;
            api.domain = newConfig.serverIp ?? ApiHost().domain;
            api.path = newConfig.path ?? ApiHost().path;
            localStorage.saveConfig(newConfig);
            Get.back();
          },
        ),
        barrierDismissible: false,
      );
    }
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
    if (!(await getLoggedUser())) return;
    EasyLoading.show();
    final response = await authRepo.login(
      username: cashierId.value,
      password: password.value,
    );
    EasyLoading.dismiss();
    response.fold(
        (l) => AppHelpers.showErrorSnackBar(
              title: LanguageKey.error.tr,
              message: LanguageKey.messageLoginFail.tr,
            ), (r) async {
      if (r == null) {
        AppHelpers.showErrorSnackBar(
          title: LanguageKey.error.tr,
          message: LanguageKey.messageLoginFail.tr,
        );
        return;
      }
      if (!(await setLoggedUser())) return;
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

  Future<bool> getLoggedUser() async {
    EasyLoading.show();
    final response = await testConnectionRepo.getLoggedUser(
      username: cashierId.value,
    );
    EasyLoading.dismiss();
    return response.fold(
      (l) {
        AppHelpers.showErrorSnackBar(
          title: LanguageKey.error.tr,
          message: l.message,
        );
        return false;
      },
      (r) {
        return true;
      },
    );
  }

  Future<bool> setLoggedUser() async {
    EasyLoading.show();
    final response = await testConnectionRepo.setLoggedUser(
      username: cashierId.value,
    );
    EasyLoading.dismiss();
    return response.fold(
      (l) {
        AppHelpers.showErrorSnackBar(
          title: LanguageKey.error.tr,
          message: l.message.toString(),
        );
        return false;
      },
      (r) {
        return r ?? false;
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
    config.value = await localStorage.getConfig();
  }
}
