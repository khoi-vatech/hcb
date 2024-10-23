import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:hcb/entities/table_entity.dart';
import 'package:hcb/language/language.dart';

class ExtensionTableSelectionDialog extends StatefulWidget {
  const ExtensionTableSelectionDialog({
    super.key,
    this.title,
    required this.selectedTable,
  });
  final String? title;
  final TableEntity selectedTable;

  @override
  State<ExtensionTableSelectionDialog> createState() => _ExtensionTableSelectionDialogState();
}

class _ExtensionTableSelectionDialogState extends State<ExtensionTableSelectionDialog> {
  String? selectedExtenstion;
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      clipBehavior: Clip.antiAliasWithSaveLayer,
      titlePadding: EdgeInsets.zero,
      title: widget.title == null
          ? null
          : Container(
              padding: const EdgeInsets.all(16),
              color: Theme.of(context).colorScheme.primaryContainer,
              child: Center(
                child: Text(
                  widget.title!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                    fontSize: 24,
                  ),
                ),
              ),
            ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownMenu<String>(
            expandedInsets: EdgeInsets.zero,
            menuHeight: 200,
            onSelected: (value) => selectedExtenstion = value,
            dropdownMenuEntries:
                widget.selectedTable.extensions?.isEmpty ?? true
                    ? []
                    : [
                        ...widget.selectedTable.extensions!.map(
                          (extension) {
                            return DropdownMenuEntry<String>(
                              value: extension,
                              label: extension,
                            );
                          },
                        )
                      ],
          ),
        ],
      ),
      actions: [
        FilledButton(
          onPressed: Get.back,
          child: Text(LanguageKey.cancel.tr),
        ),
        FilledButton(
          onPressed: () => Get.back(result: selectedExtenstion),
          child: const Text('OK'),
        ),
      ],
    );
  }
}
