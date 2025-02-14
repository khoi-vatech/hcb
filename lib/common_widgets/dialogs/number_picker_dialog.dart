import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../language/language.dart';

class NumberPickerDialog extends StatefulWidget {
  const NumberPickerDialog({
    super.key,
    this.initialNumber,
    required this.maxNumber,
    this.minNumber = 0,
  });
  final int? initialNumber;
  final int maxNumber;
  final int minNumber;

  @override
  State<NumberPickerDialog> createState() => _NumberPickerDialogState();
}

class _NumberPickerDialogState extends State<NumberPickerDialog> {
  int selectedIndex = 0;
  List<int> numbers = [];
  @override
  void initState() {
    super.initState();
    numbers = List.generate(widget.maxNumber - widget.minNumber + 1,
        (index) => index + widget.minNumber);
    selectedIndex = numbers.indexOf(widget.initialNumber ?? 0);
    if (selectedIndex == -1) selectedIndex = 0;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(12),
          ),
        ),
        height: 300,
        child: Center(
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Get.back(result: numbers[selectedIndex]),
                  child: Text(
                    LanguageKey.select.tr,
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ).paddingOnly(right: 16),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: CupertinoPicker(
                    scrollController: FixedExtentScrollController(
                      initialItem: selectedIndex,
                    ),
                    looping: true,
                    backgroundColor: Colors.white,
                    itemExtent: 50,
                    squeeze: 1,
                    magnification: 1.5,
                    onSelectedItemChanged: (value) {
                      selectedIndex = value;
                    },
                    children: numbers.map((e) {
                      return Center(
                        child: Text(
                          e.toString(),
                          style: const TextStyle(
                            fontSize: 20,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
