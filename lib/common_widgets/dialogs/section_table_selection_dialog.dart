import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import 'package:hcb/core/repos/section_repo.dart';
import 'package:hcb/entities/section_entity.dart';
import 'package:hcb/entities/table_entity.dart';
import 'package:hcb/language/language.dart';

import '../../core/repos/order_repo.dart';
import '../../core/repos/table_repo.dart';

class SectionTableSelectionDialog extends StatefulWidget {
  const SectionTableSelectionDialog({
    super.key,
    this.title,
    required this.sectionRepo,
    required this.tableRepo,
    required this.orderRepo,
  });
  final String? title;
  final SectionRepo sectionRepo;
  final TableRepo tableRepo;
  final OrderRepo orderRepo;

  @override
  State<SectionTableSelectionDialog> createState() =>
      _SectionTableSelectionDialogState();
}

class _SectionTableSelectionDialogState
    extends State<SectionTableSelectionDialog> {
  List<SectionEntity> sections = [];
  SectionEntity? selectedSection;
  List<TableEntity> tables = [];
  TableEntity? selectedTable;
  TextEditingController sectionController = TextEditingController();
  TextEditingController tableController = TextEditingController();

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    EasyLoading.show();
    await getSections();
  }

  Future<void> getSections() async {
    final response = await widget.sectionRepo.getSections();
    response.fold(
      (l) => Get.back,
      (r) {
        if (r?.isEmpty ?? true) Get.back();
        setState(() {
          sections = r!;
          selectedSection = sections.first;
          sectionController.text = selectedSection?.name ?? '';
        });
        getTables();
      },
    );
  }

  Future<void> getTables() async {
    final response =
        await widget.tableRepo.getTables(id: selectedSection?.id ?? '');
    response.fold(
      (l) => Get.back,
      (r) async {
        tables = r ?? [];
        await getOrderIdByTable();
        setState(() {
          selectedTable = tables.first;
          tableController.text = selectedTable?.id ?? '';
        });
      },
    );
  }

  Future<void> getOrderIdByTable() async {
    EasyLoading.show();
    for (final table in tables) {
      final response = await widget.orderRepo.getOrderIdByTable(table: table);
      response.fold(
        (l) {},
        (r) {
          if (r != null) {
            final index = tables.indexWhere((element) => element.id == r.id);
            if (index != -1) {
              tables[index] = r;
            }
          }
        },
      );
    }
    setState(() {
      tables.removeWhere(
          (table) => table.orderId != null || table.openBy != null);
    });
    EasyLoading.dismiss();
  }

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
          DropdownMenu<SectionEntity>(
            controller: sectionController,
            label: Text(LanguageKey.section.tr),
            expandedInsets: EdgeInsets.zero,
            menuHeight: 200,
            onSelected: (value) async {
              setState(() {
                selectedSection = value;
                selectedTable = null;
                tableController.clear();
              });
              await getTables();
            },
            dropdownMenuEntries: sections.map(
              (section) {
                return DropdownMenuEntry<SectionEntity>(
                  value: section,
                  label: section.name ?? '',
                );
              },
            ).toList(),
          ),
          const Gap(16),
          DropdownMenu<TableEntity>(
            controller: tableController,
            label: Text(LanguageKey.table.tr),
            expandedInsets: EdgeInsets.zero,
            menuHeight: 200,
            onSelected: (value) => selectedTable = value,
            dropdownMenuEntries: tables.map(
              (table) {
                return DropdownMenuEntry<TableEntity>(
                  value: table,
                  label: table.id ?? '',
                );
              },
            ).toList(),
          ),
        ],
      ),
      actions: [
        FilledButton(
          onPressed: Get.back,
          child: Text(LanguageKey.cancel.tr),
        ),
        FilledButton(
          onPressed: selectedTable != null
              ? () => Get.back(result: selectedTable)
              : null,
          child: const Text('OK'),
        ),
      ],
    );
  }
}
