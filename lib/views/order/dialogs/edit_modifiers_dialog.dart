import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import '../../../entities/combo_entity.dart';
import '../../../language/language.dart';
import '../widgets/data_row_widget.dart';
import '../widgets/page_view_nav_widget.dart';

class EditModifiersDialog extends StatefulWidget {
  const EditModifiersDialog({
    super.key,
    required this.orderName,
    required this.combos,
    required this.onEditModifiers,
  });
  final String orderName;
  final List<ComboEntity> combos;
  final Function(List<ComboEntity> combos) onEditModifiers;

  @override
  State<EditModifiersDialog> createState() => _EditModifiersDialogState();
}

class _EditModifiersDialogState extends State<EditModifiersDialog> {
  int _index = 0;
  List<int> totalQuantity = [];
  List<bool> modifierQuantityValidation = [];
  Map<ComboEntity, List<int>> modifiersQuantity = {};

  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _index);
    totalQuantity = List.generate(
      widget.combos.length,
      (index) => 0,
    );
    modifierQuantityValidation = List.generate(
      widget.combos.length,
      (index) {
        if ((widget.combos[index].modifierId?.isEmpty ?? true) &&
            (widget.combos[index].modifiers?.isEmpty ?? true)) {
          return true;
        }
        return widget.combos[index].canEditQuantity == true;
      },
    );
    for (ComboEntity combo in widget.combos) {
      modifiersQuantity[combo] = combo.modifiers
              ?.map(
                (e) => 0,
              )
              .toList() ??
          [];
    }
  }

  void onChangedTotal(ComboEntity combo, List<int> quantities) {
    setState(() {
      totalQuantity[widget.combos.indexOf(combo)] =
          quantities.reduce((a, b) => a + b);
    });
    onCheckModifierQuantity(combo);
  }

  void onCheckModifierQuantity(ComboEntity combo) {
    setState(() {
      if (combo.canEditQuantity == true) {
        modifierQuantityValidation[widget.combos.indexOf(combo)] =
            totalQuantity[widget.combos.indexOf(combo)] <= combo.quantity!;
      } else {
        modifierQuantityValidation[widget.combos.indexOf(combo)] =
            totalQuantity[widget.combos.indexOf(combo)] == combo.quantity!;
      }
    });
  }

  void onEditModifiers() {
    List<ComboEntity> newCombos = [];
    for (ComboEntity combo in widget.combos) {
      newCombos.add(
        combo.copyWith(
          modifiers: combo.modifiers
              ?.asMap()
              .map(
                (index, modifier) => MapEntry(
                  index,
                  modifier.copyWith(
                    quantity: modifiersQuantity[combo]![index].toDouble(),
                  ),
                ),
              )
              .values
              .toList(),
        ),
      );
    }
    widget.onEditModifiers.call(newCombos);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Dialog(
      clipBehavior: Clip.antiAliasWithSaveLayer,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 64),
      child: SizedBox(
        height: size.height > 1000 ? size.height * .5 : size.height * .6,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              color: Theme.of(context).colorScheme.primaryContainer,
              child: Center(
                child: Text(
                  widget.orderName,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                    fontSize: 24,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: PageView.builder(
                      controller: _pageController,
                      onPageChanged: (index) => setState(() {
                        _index = index;
                      }),
                      itemCount: widget.combos.length,
                      itemBuilder: (context, index) {
                        final combo = widget.combos[index];
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Gap(16),
                            if (combo.modifiers?.isEmpty ?? true)
                              Text(
                                combo.descName ?? '',
                                style: const TextStyle(
                                  fontSize: 16,
                                ),
                              ),
                            if (combo.modifiers?.isNotEmpty ?? false)
                              Row(
                                children: [
                                  Text(
                                    LanguageKey.maxTotalQuantity.tr,
                                    style: const TextStyle(fontSize: 20),
                                  ),
                                  const Gap(16),
                                  Text(
                                    '${totalQuantity[index].toString()}/${combo.quantity}',
                                    style: const TextStyle(
                                      fontSize: 20,
                                    ),
                                  ),
                                ],
                              ),
                            if (!modifierQuantityValidation[index] &&
                                totalQuantity[index] != 0) ...[
                              Text(
                                combo.canEditQuantity == true
                                    ? LanguageKey.equalTotalQuantity.trParams({
                                        'quantity': '${combo.quantity}',
                                      })
                                    : LanguageKey.maxTotalQuantityExceeded.tr,
                                style: const TextStyle(
                                  color: Colors.red,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                            const Gap(16),
                            Expanded(
                              child: SingleChildScrollView(
                                child: Column(
                                  children: [
                                    if (combo.modifiers?.isNotEmpty ??
                                        false) ...[
                                      Builder(builder: (context) {
                                        final modifiers = combo.modifiers!;
                                        return DataRowWidget(
                                          maxQuantity: combo.quantity!,
                                          modifiers: modifiers,
                                          modifiersQuantity:
                                              modifiersQuantity[combo]!,
                                          onChanged: (modsQuantity) {
                                            modifiersQuantity[combo] =
                                                modsQuantity;
                                            onChangedTotal(
                                              combo,
                                              modifiersQuantity[combo]!,
                                            );
                                          },
                                        );
                                      }),
                                    ],
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ).paddingSymmetric(horizontal: 36);
                      },
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: PageViewNavWidget(
                        pageController: _pageController,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Gap(16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                widget.combos.length,
                (index) => GestureDetector(
                  onTap: () {
                    _pageController.animateToPage(
                      index,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  },
                  child: Container(
                    height: 15,
                    width: 15,
                    decoration: BoxDecoration(
                      color: _index == index
                          ? Theme.of(context).primaryColor
                          : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: _index != index
                          ? Border.all(
                              color: Theme.of(context).primaryColor,
                              width: 1,
                            )
                          : null,
                    ),
                    margin: EdgeInsets.only(
                      right: index < widget.combos.length - 1 ? 12 : 0,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Get.back(result: false),
                    style: TextButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(
                          color: Theme.of(context).primaryColor,
                          width: 2,
                        ),
                      ),
                    ),
                    child: Text(LanguageKey.close.tr),
                  ),
                  const Gap(16),
                  FilledButton(
                    onPressed: modifierQuantityValidation.any(
                      (element) => !element,
                    )
                        ? null
                        : () {
                            onEditModifiers();
                            Get.back(result: true);
                          },
                    child: const Text('OK'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
