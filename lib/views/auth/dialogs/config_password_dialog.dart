import '../../../utils/app_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../language/language.dart';
import '../../../utils/app_helpers.dart';

class ConfirmPasswordDialog extends StatefulWidget {
  const ConfirmPasswordDialog({
    super.key,
    this.title,
  });
  final String? title;

  @override
  State<ConfirmPasswordDialog> createState() => _ConfirmPasswordDialogState();
}

class _ConfirmPasswordDialogState extends State<ConfirmPasswordDialog> {
  String password = '';
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      clipBehavior: Clip.antiAliasWithSaveLayer,
      titlePadding: EdgeInsets.zero,
      title: widget.title == null
          ? null
          : Container(
              padding: const EdgeInsets.all(16),
              color: Theme.of(context).colorScheme.primaryContainer,
              child: Center(
                child: Text(
                  widget.title!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                    fontSize: 24,
                  ),
                ),
              ),
            ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          TextField(
            decoration: InputDecoration(
              labelText: LanguageKey.password.tr,
              border: const OutlineInputBorder(),
            ),
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            keyboardType: TextInputType.number,
            obscureText: true,
            onChanged: (value) => password = value,
          ),
        ],
      ),
      actions: <Widget>[
        FilledButton(
          onPressed: () {
            final String dateTimes = DateTime.now().toPassString;
            if (password == dateTimes) {
              Get.back(result: true);
              return;
            }
            AppHelpers.showErrorSnackBar(
              title: LanguageKey.error.tr,
              message: LanguageKey.passwordIncorrect.tr,
            );
          },
          child: Text(LanguageKey.confirm.tr),
        ),
        FilledButton(
          onPressed: Get.back,
          child: Text(LanguageKey.cancel.tr),
        ),
      ],
    );
  }
}
