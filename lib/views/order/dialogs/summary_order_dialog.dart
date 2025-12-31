import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import 'package:order/entities/order_entity.dart';
import 'package:order/language/language.dart';

import '../../../../../utils/app_extensions.dart';

class SummaryOrderDialog extends StatefulWidget {
  const SummaryOrderDialog({
    super.key,
    required this.totalPriceWithTax,
    required this.taxAmount,
    required this.orders,
  });
  final int totalPriceWithTax;
  final int taxAmount;
  final List<OrderEntity> orders;

  @override
  State<SummaryOrderDialog> createState() => _SummaryOrderDialogState();
}

class _SummaryOrderDialogState extends State<SummaryOrderDialog> {
  List<Widget> orderRows = [];
  @override
  void initState() {
    super.initState();
    groupedDulicateOrder();
  }

  void groupedDulicateOrder() {
    List<OrderEntity> uniqueOrders = [];
    for (var order in widget.orders) {
      if (order.subMenuEntity == null) continue;
      final duplicatedOrderIndex = uniqueOrders.indexWhere(
          (element) => (element.subMenuEntity?.id == order.subMenuEntity!.id));
      if (duplicatedOrderIndex != -1 &&
          !order.subMenuEntity!.isCombo &&
          !order.subMenuEntity!.isOpen) {
        OrderEntity newOrder = uniqueOrders[duplicatedOrderIndex];
        newOrder = newOrder.copyWith(
          quantity: (newOrder.quantity ?? 0) + (order.quantity ?? 0),
        );
        uniqueOrders[duplicatedOrderIndex] = newOrder;
      } else {
        uniqueOrders.add(order);
      }
    }
    orderRows = uniqueOrders.expand((order) {
      return [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 4,
          children: [
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 32, child: Text('${order.quantity ?? ''}')),
                  Expanded(
                    child: Text(order.subMenuEntity?.descName ?? ''),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 80,
              child: Align(
                alignment: Alignment.topRight,
                child: Wrap(
                  children: [
                    Text(order.totalPrice.toCurrency),
                  ],
                ),
              ),
            ),
          ],
        ),
        if ((order.subMenuEntity?.isCombo ?? false) &&
            (order.subMenuEntity?.combos?.isNotEmpty ?? false)) ...[
          const Gap(2),
          ...order.subMenuEntity!.combos!.expand((combo) {
            return [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                spacing: 4,
                children: [
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                            width: 32, child: Text('${combo.quantity ?? ''}')),
                        Expanded(
                          child: Text(
                            combo.descName ?? '',
                            style: const TextStyle(fontStyle: FontStyle.italic),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 80,
                    child: Align(
                      alignment: Alignment.topRight,
                      child: Wrap(
                        children: [
                          Text(((combo.quantity ?? 1) * (combo.price))
                              .ceil()
                              .toCurrency),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              if (!(combo.modifiers?.isEmpty ?? true) &&
                  (combo.modifierId?.isNotEmpty ?? false)) ...[
                const Gap(2),
                ...combo.modifiers!.map((modifier) {
                  return Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      spacing: 4,
                      children: [
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                  width: 32,
                                  child: Text('${modifier.quantity ?? ''}')),
                              Expanded(
                                child: Text(
                                  modifier.descName ?? '',
                                  style: const TextStyle(
                                      fontStyle: FontStyle.italic),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 80,
                          child: Align(
                            alignment: Alignment.topRight,
                            child: Wrap(
                              children: [
                                Text(((modifier.quantity ?? 1) *
                                        (modifier.price ?? 0))
                                    .ceil()
                                    .toCurrency),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
                const Gap(4),
              ]
            ];
          }),
          const Gap(8),
        ],
      ];
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final boxWidth = size.width - 32;
    const dashWidth = 5;
    final dashCount = (boxWidth / (2 * dashWidth)).floor();
    return SizedBox(
      width: size.width - 32,
      child: AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        insetPadding: const EdgeInsets.symmetric(horizontal: 32),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 4,
              children: [
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                          width: 32,
                          child: Text(
                            LanguageKey.quantityAbbr.tr,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          )),
                      Expanded(
                        child: Text(
                          LanguageKey.name.tr,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 80,
                  child: Align(
                    alignment: Alignment.topRight,
                    child: Wrap(
                      children: [
                        Text(
                          LanguageKey.price.tr,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const Gap(4),
            ...orderRows,
            const Gap(8),
            Flex(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              direction: Axis.horizontal,
              children: List.generate(dashCount, (_) {
                return SizedBox(
                  width: 5,
                  height: 1,
                  child: DecoratedBox(
                    decoration:
                        BoxDecoration(color: Theme.of(context).dividerColor),
                  ),
                );
              }),
            ),
            const Gap(8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('VAT:'),
                Text(widget.taxAmount.toCurrency),
              ],
            ),
            const Gap(8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${LanguageKey.total.tr}:'),
                Text(widget.totalPriceWithTax.toCurrency),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
