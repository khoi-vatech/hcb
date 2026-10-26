import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../language/language.dart';

class NumberPickerDialog extends StatefulWidget {
  const NumberPickerDialog({
    super.key,
    this.initialNumber,
    required this.maxNumber,
    this.minNumber = 0,
    this.isPerson = false,
  });

  final int? initialNumber;
  final int maxNumber;
  final int minNumber;
  final bool isPerson;

  @override
  State<NumberPickerDialog> createState() => _NumberPickerDialogState();
}

class _NumberPickerDialogState extends State<NumberPickerDialog> {
  int selectedIndex = 0;
  List<int> numbers = [];
  TextEditingController textController = TextEditingController();
  @override
  void initState() {
    super.initState();
    numbers = List.generate(
      widget.maxNumber - widget.minNumber + 1,
      (index) => index + widget.minNumber,
    );
    selectedIndex = numbers.indexOf(widget.initialNumber ?? 0);
    if (selectedIndex == -1) selectedIndex = 0;
    textController.addListener(() {
      final text = textController.text;
      final value = int.tryParse(text);
      if (value != null) {
        final index = numbers.indexOf(value);
        if (index != -1) {
          setState(() {
            selectedIndex = index;
          });
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: FocusScope.of(context).unfocus,
        child: Container(
          color: Colors.white,
          height: 300,
          child: Center(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => Get.back(
                      result: textController.text.isNotEmpty
                          ? int.tryParse(textController.text) ??
                                numbers[selectedIndex]
                          : numbers[selectedIndex],
                    ),
                    child: Text(
                      LanguageKey.select.tr,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ).paddingOnly(right: 16),
                Expanded(
                  child: Row(
                    children: [
                      if (widget.isPerson)
                        Expanded(
                          flex: 1,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextField(
                              decoration: InputDecoration(
                                border: const OutlineInputBorder(),
                                labelText: LanguageKey.persons.tr,
                              ),
                              controller: textController,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      Expanded(
                        flex: 1,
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
                              textController.text = numbers[selectedIndex]
                                  .toString();
                            },
                            children: numbers.map((e) {
                              return Center(
                                child: Text(
                                  e.toString(),
                                  style: const TextStyle(fontSize: 20),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
