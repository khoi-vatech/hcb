import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../language/language.dart';

class QuantityPriceSelectionDialog extends StatelessWidget {
  QuantityPriceSelectionDialog({
    super.key,
  });
  final TextEditingController quantityController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final ValueNotifier<bool> isOKButtonEnabled = ValueNotifier(false);
  @override
  Widget build(BuildContext context) {
    quantityController.addListener(() {
      isOKButtonEnabled.value = quantityController.text.isNotEmpty &&
          priceController.text.isNotEmpty &&
          (int.tryParse(quantityController.text) ?? 0) > 0 &&
          (int.tryParse(priceController.text) ?? 0) > 0;
    });
    priceController.addListener(() {
      isOKButtonEnabled.value = quantityController.text.isNotEmpty &&
          priceController.text.isNotEmpty &&
          (int.tryParse(quantityController.text) ?? 0) > 0 &&
          (int.tryParse(priceController.text) ?? 0) > 0;
    });
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: quantityController,
            decoration: InputDecoration(
              border: const OutlineInputBorder(),
              labelText: LanguageKey.quantity.tr,
            ),
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          ),
          const Gap(8),
          TextField(
            controller: priceController,
            decoration: InputDecoration(
              border: const OutlineInputBorder(),
              labelText: LanguageKey.price.tr,
            ),
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          ),
        ],
      ),
      actions: [
        FilledButton(
          onPressed: Get.back,
          child: Text(LanguageKey.cancel.tr),
        ),
        ValueListenableBuilder(
            valueListenable: isOKButtonEnabled,
            builder: (context, value, child) {
              return FilledButton(
                onPressed: isOKButtonEnabled.value
                    ? () => Get.back(result: (
                          quantity: int.tryParse(quantityController.text) ?? 1,
                          price: int.tryParse(priceController.text) ?? 1
                        ))
                    : null,
                child: const Text('OK'),
              );
            }),
      ],
    );
  }
}
