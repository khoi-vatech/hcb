import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:order/language/language.dart';

class PersonInputDialog extends StatefulWidget {
  const PersonInputDialog({super.key, this.quantity = 1});
  final int quantity;

  @override
  State<PersonInputDialog> createState() => _PersonInputDialogState();
}

class _PersonInputDialogState extends State<PersonInputDialog> {
  final TextEditingController quantityController = TextEditingController();
  final ValueNotifier<bool> isOKButtonEnabled = ValueNotifier(false);

  @override
  void initState() {
    super.initState();
    quantityController.text =
        widget.quantity == 0 ? 1.toString() : widget.quantity.toString();
    isOKButtonEnabled.value = quantityController.text.isNotEmpty &&
        (int.tryParse(quantityController.text) ?? 0) > 0;
    quantityController.addListener(() {
      isOKButtonEnabled.value = quantityController.text.isNotEmpty &&
          (int.tryParse(quantityController.text) ?? 0) > 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16),
      content: TextField(
        controller: quantityController,
        decoration: InputDecoration(
          border: const OutlineInputBorder(),
          labelText: LanguageKey.persons.tr,
        ),
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      ),
      actions: [
        ValueListenableBuilder(
            valueListenable: isOKButtonEnabled,
            builder: (context, value, child) {
              return FilledButton(
                onPressed: isOKButtonEnabled.value
                    ? () => Get.back(
                        result: int.tryParse(quantityController.text) ?? 0)
                    : null,
                child: const Text('OK'),
              );
            }),
      ],
    );
  }
}
