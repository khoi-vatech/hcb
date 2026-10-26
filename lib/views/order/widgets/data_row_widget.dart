import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../entities/modifier_item_entity.dart';
import '../../../common_widgets/dialogs/number_picker_dialog.dart';

class DataRowWidget extends StatefulWidget {
  const DataRowWidget({
    super.key,
    required this.modifiers,
    required this.maxQuantity,
    required this.modifiersQuantity,
    this.onChanged,
  });

  final List<ModifierItemEntity> modifiers;
  final int maxQuantity;
  final List<int> modifiersQuantity;
  final Function(List<int>)? onChanged;

  @override
  State<DataRowWidget> createState() => _DataRowWidgetState();
}

class _DataRowWidgetState extends State<DataRowWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: widget.modifiers
          .asMap()
          .map(
            (modifierIndex, modifier) => MapEntry(
              modifierIndex,
              Padding(
                padding: EdgeInsets.only(
                    bottom:
                        modifierIndex < widget.modifiers.length - 1 ? 8 : 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        '${modifier.descName}',
                        style: const TextStyle(
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const Gap(16),
                    GestureDetector(
                      onTap: () async {
                        final selectedQuantity =
                            await showCupertinoModalPopup<int?>(
                          context: context,
                          builder: (context) => NumberPickerDialog(
                            maxNumber: widget.maxQuantity,
                            initialNumber:
                                widget.modifiersQuantity[modifierIndex],
                          ),
                        );
                        if (selectedQuantity == null) return;
                        setState(() {
                          widget.modifiersQuantity[modifierIndex] =
                              selectedQuantity;
                          widget.onChanged?.call(widget.modifiersQuantity);
                        });
                      },
                      child: Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: Theme.of(context).splashColor,
                          border: Border.all(
                            color: Colors.black,
                            width: 1,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            '${widget.modifiersQuantity[modifierIndex]}',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
          .values
          .toList(),
    );
  }
}
