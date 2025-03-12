import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:order/language/language.dart';
import '../../../../../utils/app_extensions.dart';

class TotalPriceDialog extends StatelessWidget {
  const TotalPriceDialog({
    super.key,
    required this.totalPriceWithoutTax,
    required this.taxAmount,
    required this.totalPriceWithTax,
  });
  final int totalPriceWithoutTax;
  final int taxAmount;
  final int totalPriceWithTax;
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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${LanguageKey.price.tr}:'),
                Text(totalPriceWithoutTax.toCurrency),
              ],
            ),
            const Gap(8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('VAT:'),
                Text(taxAmount.toCurrency),
              ],
            ),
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
                Text('${LanguageKey.total.tr}:'),
                Text(totalPriceWithTax.toCurrency),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
