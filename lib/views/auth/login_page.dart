import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_exit_app/flutter_exit_app.dart';
import 'package:flutter_svg/flutter_svg.dart';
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
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        centerTitle: true,
        title: Text(
          LanguageKey.login.tr,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        actions: [
          CustomPopupMenuButtonWidget<String>(
            icon: const Icon(Icons.settings),
            position: PopupMenuPosition.under,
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
                        FocusScope.of(context).requestFocus(FocusNode());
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
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxHeight: size.height * 0.3,
                      ),
                      child: Obx(
                        () => (controller.config.value?.imgUrl?.isNotEmpty ??
                                false)
                            ? CachedNetworkImage(
                                fit: BoxFit.contain,
                                imageUrl: controller.config.value!.imgUrl!,
                                progressIndicatorBuilder:
                                    (context, url, progress) => Center(
                                  child: CircularProgressIndicator(
                                    value: progress.progress,
                                  ),
                                ),
                                errorWidget: (context, url, error) =>
                                    const Icon(
                                  Icons.image_not_supported_rounded,
                                  size: 100,
                                ),
                              )
                            : SvgPicture.asset(
                                fit: BoxFit.contain,
                                AppAssests.logo,
                                width: size.width,
                              ),
                      ),
                    ),
                    const Gap(16),
                    TextField(
                      autofocus: false,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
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
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly
                        ],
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
                          minimumSize:
                              Size.fromHeight(size.height > 690 ? 48 : 56),
                        ),
                        child: Text(LanguageKey.login.tr),
                      ),
                    ),
                    const Gap(16),
                    FilledButton(
                      onPressed: () =>
                          FlutterExitApp.exitApp(iosForceExit: Platform.isIOS),
                      style: FilledButton.styleFrom(
                        minimumSize:
                            Size.fromHeight(size.height > 690 ? 48 : 56),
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
