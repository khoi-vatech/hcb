import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:hcb/entities/table_entity.dart';
import 'package:hcb/language/language.dart';

class TableSelectionDialog extends StatefulWidget {
  const TableSelectionDialog({
    super.key,
    this.title,
    this.tables,
    this.isInsertNullTable = true,
  });
  final String? title;
  final List<TableEntity>? tables;
  final bool isInsertNullTable;

  @override
  State<TableSelectionDialog> createState() => _TableSelectionDialogState();
}

class _TableSelectionDialogState extends State<TableSelectionDialog> {
  TableEntity? selectedTable = TableEntity();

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
          DropdownMenu<TableEntity>(
            expandedInsets: EdgeInsets.zero,
            menuHeight: 200,
            onSelected: (value) => selectedTable = value,
            dropdownMenuEntries: widget.tables == null
                ? []
                : [
                    if (widget.isInsertNullTable)
                      DropdownMenuEntry(value: TableEntity(), label: ''),
                    ...widget.tables!.map(
                      (table) {
                        return DropdownMenuEntry<TableEntity>(
                          value: table,
                          label: table.id ?? '',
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
          onPressed: () => Get.back(result: selectedTable),
          child: const Text('OK'),
        ),
      ],
    );
  }
}
