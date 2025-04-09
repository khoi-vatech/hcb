import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import 'package:order/entities/combo_entity.dart';
import 'package:order/entities/remark_entity.dart';
import 'package:order/entities/sub_menu_entity.dart';
import 'package:order/language/language.dart';
import 'package:order/views/order/widgets/modifier_remark_widget.dart';

class QuantityInputDialog extends StatefulWidget {
  const QuantityInputDialog({
    super.key,
    required this.quantity,
    required this.subMenuEntity,
    required this.remarks,
  });
  final int quantity;
  final SubMenuEntity subMenuEntity;
  final Future<List<RemarkEntity>?> Function(String) remarks;

  @override
  State<QuantityInputDialog> createState() => _QuantityInputDialogState();
}

class _QuantityInputDialogState extends State<QuantityInputDialog> {
  final TextEditingController quantityController = TextEditingController();
  final ValueNotifier<bool> isOKButtonEnabled = ValueNotifier(false);
  late SubMenuEntity newSubMenuEntity;

  @override
  void initState() {
    super.initState();
    newSubMenuEntity = widget.subMenuEntity;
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
      title: Text(newSubMenuEntity.name ?? ''),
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
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Builder(builder: (context) {
                List<Widget> list = [];

                newSubMenuEntity.combos?.forEach(
                  (combo) async {
                    if (combo.modifiers?.isEmpty ??
                        true && combo.quantity != null) {
                      list.add(FutureBuilder(
                          future: widget.remarks(combo.id ?? ''),
                          builder: (context, snapshot) {
                            return ModifierRemarkWidget(
                              title: combo.name ?? '',
                              remark: combo.remark ?? '',
                              remarks: snapshot.data,
                              onChangedRemark: (value) {
                                newSubMenuEntity = newSubMenuEntity.copyWith(
                                  combos: newSubMenuEntity.combos?.map((e) {
                                    if (e.id == combo.id) {
                                      return e.copyWith(
                                        remark: value,
                                      );
                                    }
                                    return e;
                                  }).toList(),
                                );
                              },
                            );
                          }));
                    } else {
                      combo.modifiers?.forEach((modifier) async {
                        list.add(FutureBuilder(
                            future: widget.remarks(combo.id ?? ''),
                            builder: (context, snapshot) {
                              return ModifierRemarkWidget(
                                title: modifier.name ?? '',
                                remark: modifier.remark ?? '',
                                remarks: snapshot.data,
                                onChangedRemark: (value) {
                                  List<ComboEntity> newCombos =
                                      newSubMenuEntity.combos?.map((newCombo) {
                                            return newCombo.copyWith(
                                                modifiers: newCombo.modifiers
                                                    ?.map((newModifier) {
                                              if (newModifier.id ==
                                                  modifier.id) {
                                                return newModifier.copyWith(
                                                  remark: value,
                                                );
                                              } else {
                                                return newModifier;
                                              }
                                            }).toList());
                                          }).toList() ??
                                          [];
                                  newSubMenuEntity = newSubMenuEntity.copyWith(
                                    combos: newCombos,
                                  );
                                },
                              );
                            }));
                      });
                    }
                  },
                );

                return list.isNotEmpty
                    ? Column(
                        spacing: 4,
                        children: list,
                      )
                    : const SizedBox.shrink();
              }),
            ),
          ),
        ],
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
                        result: (
                          quantity:
                              (int.tryParse(quantityController.text) ?? 0),
                          subMenu: newSubMenuEntity,
                        ),
                      )
                  : null,
              child: const Text('OK'),
            );
          },
        ),
      ],
    );
  }
}
