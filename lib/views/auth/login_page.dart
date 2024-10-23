import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_exit_app/flutter_exit_app.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import '../../language/language.dart';
import '../../utils/app_assets.dart';
import '../../utils/app_enum.dart';
import 'login_controller.dart';
import 'widgets/custom_popup_menu_button_widget.dart';
import 'widgets/custom_popup_menu_item_widget.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        centerTitle: true,
        title: Text(
          LanguageKey.login.tr,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        actions: [
          Obx(
            () => controller.settingCountPressed.value == 0
                ? CustomPopupMenuButtonWidget<String>(
                    icon: const Icon(Icons.settings, color: Colors.transparent),
                    position: PopupMenuPosition.under,
                    onClosed: () => controller.settingCountPressed.value = 2,
                    items: (context) {
                      return [
                        CustomPopupMenuItemWidget(
                          value: LanguageKey.configuration,
                          onTap: () => controller.showConfig(context),
                          child: Text(LanguageKey.configuration.tr),
                        ),
                        CustomPopupMenuItemWidget(
                          padding: EdgeInsets.zero,
                          value: LanguageKey.changeLanguage,
                          child: SizedBox(
                            width: double.infinity,
                            height: context.size?.height ?? 100,
                            child: CustomPopupMenuButtonWidget<LocaleType>(
                              position: PopupMenuPosition.under,
                              onSelected: (value) {
                                controller.onChangeLocaleType(value);
                                Get.back();
                                FocusScope.of(context)
                                    .requestFocus(FocusNode());
                              },
                              padding: EdgeInsets.zero,
                              items: (context) => [
                                CustomPopupMenuItemWidget(
                                  value: LocaleType.english,
                                  child: Text(
                                    LocaleType.english.getName,
                                  ),
                                ),
                                CustomPopupMenuItemWidget(
                                  value: LocaleType.vietnamese,
                                  child: Text(
                                    LocaleType.vietnamese.getName,
                                  ),
                                ),
                              ],
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  LanguageKey.changeLanguage.tr,
                                ).paddingOnly(left: 12),
                              ),
                            ),
                          ),
                        ),
                      ];
                    },
                  )
                : GestureDetector(
                    onTap: () {
                      if (controller.settingCountPressed > 0) {
                        controller.settingCountPressed.value--;
                      }
                    },
                    child: const Icon(
                      Icons.settings,
                      size: 48,
                      color: Colors.transparent,
                    ),
                  ),
          ),
        ],
      ),
      body: SafeArea(
        child: PopScope(
          canPop: false,
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: FocusScope.of(context).unfocus,
            child: Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Gap(16),
                    Image.asset(AppAssests.logoMesa),
                    const Gap(16),
                    TextField(
                      autofocus: false,
                      decoration: const InputDecoration(
                        labelText: 'Cashier ID',
                        border: OutlineInputBorder(),
                      ),
                      onChanged: controller.onCashierIdChanged,
                      textInputAction: TextInputAction.next,
                    ),
                    const Gap(16),
                    Obx(
                      () => TextField(
                        decoration: InputDecoration(
                          labelText: LanguageKey.password.tr,
                          border: const OutlineInputBorder(),
                          suffixIcon: IconButton(
                            onPressed: controller.onShowPassword,
                            icon: Icon(
                              controller.isShowPassword.value
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                          ),
                        ),
                        onChanged: controller.onPasswordChanged,
                        onSubmitted: (_) => controller.login(),
                        obscureText: !controller.isShowPassword.value,
                      ),
                    ),
                    const Gap(16),
                    Obx(
                      () => FilledButton(
                        onPressed: controller.cashierId.value.isNotEmpty &&
                                controller.password.value.isNotEmpty
                            ? controller.login
                            : null,
                        style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(48),
                        ),
                        child: Text(LanguageKey.login.tr),
                      ),
                    ),
                    const Gap(16),
                    FilledButton(
                      onPressed: () =>
                          FlutterExitApp.exitApp(iosForceExit: Platform.isIOS),
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                      ),
                      child: Text(LanguageKey.exit.tr),
                    ),
                    const Gap(36),
                  ],
                ).paddingSymmetric(horizontal: 16),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
