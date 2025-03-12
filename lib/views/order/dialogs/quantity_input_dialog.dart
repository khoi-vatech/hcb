import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import 'package:order/entities/sub_menu_entity.dart';
import 'package:order/language/language.dart';

class QuantityInputDialog extends StatefulWidget {
  const QuantityInputDialog({
    super.key,
    required this.quantity,
    required this.subMenuEntity,
  });
  final int quantity;
  final SubMenuEntity subMenuEntity;

  @override
  State<QuantityInputDialog> createState() => _QuantityInputDialogState();
}

class _QuantityInputDialogState extends State<QuantityInputDialog> {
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
      title: Text(widget.subMenuEntity.name ?? ''),
      content: TextField(
        controller: quantityController,
        decoration: InputDecoration(
          border: const OutlineInputBorder(),
          labelText: LanguageKey.quantity.tr,
        ),
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      ),
      actions: [
        TextButton(
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(
                color: Theme.of(context).primaryColor,
                width: 2,
              ),
            ),
          ),
          onPressed: Get.back,
          child: Text(LanguageKey.cancel.tr),
        ),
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
