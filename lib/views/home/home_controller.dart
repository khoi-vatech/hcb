import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import '../../../utils/app_helpers.dart';
import '../../../common_widgets/dialogs/table_selection_dialog.dart';
import '../../../common_widgets/dialogs/extension_table_selection_dialog.dart';
import '../../../core/repos/order_repo.dart';
import '../../../core/repos/section_repo.dart';
import '../../../core/repos/table_repo.dart';
import '../../../entities/arguments/order_argument_entity.dart';
import '../../../entities/section_entity.dart';
import '../../../entities/table_entity.dart';
import '../../../language/language.dart';
import '../../../utils/app_route.dart';
import '../../../utils/app_state.dart';

class HomeController extends GetxController {
  final SectionRepo sectionRepo;
  final TableRepo tableRepo;
  final OrderRepo orderRepo;
  final AppState appState;

  Rx<List<TableEntity>> tables = Rx<List<TableEntity>>([]);
  Rx<List<SectionEntity>> sections = Rx<List<SectionEntity>>([]);
  Rx<String> userName = ''.obs;
  HomeController({
    required this.sectionRepo,
    required this.tableRepo,
    required this.orderRepo,
    required this.appState,
  });
  Rxn<SectionEntity> selectedSection = Rxn();
  Timer? timer;

  Timer get autoRefresh => Timer.periodic(
        const Duration(seconds: 10),
        (timer) => getTables(isAutoRefresh: true),
      );

  Future<void> onRefresh() async {
    timer?.cancel();
    fetchData();
  }

  Future<void> onRefreshTables() async {
    timer?.cancel();
    await getTables();
    timer = autoRefresh;
  }

  Future<void> selectSession(SectionEntity? value) async {
    selectedSection.value = value!;
    timer?.cancel();
    tables.value = [];
    tables.refresh();
    await getTables();
    timer = autoRefresh;
  }

  List<TableEntity> getAvailableTables(TableEntity table) => tables.value
      .where((element) => element.orderId == null && element.id != table.id)
      .toList();

  Future<void> selectTable(int index) async {
    await getTables();
    TableEntity table = tables.value[index];
    TableEntity? tableGrouped;
    String? tableExtension;
    final hasExtensionOverOne =
        table.extensions != null && table.extensions!.length > 1;
    if (table.openBy != null && table.openBy!.isNotEmpty) {
      final tableOpenedBy = table.openBy!;
      AppHelpers.showWarningSnackBar(
        title: LanguageKey.warning.tr,
        message: LanguageKey.messageTableOpenByParams.trParams({
          'openBy': tableOpenedBy,
        }),
      );
      return;
    }
    timer?.cancel();
    if (table.orderId == null) {
      tableGrouped = await Get.dialog(
        barrierDismissible: false,
        PopScope(
          canPop: false,
          child: TableSelectionDialog(
            title: LanguageKey.selectGroupedTable.tr,
            tables: getAvailableTables(table),
          ),
        ),
      );
    }
    if (hasExtensionOverOne) {
      tableExtension = await Get.dialog(
        barrierDismissible: false,
        PopScope(
          canPop: false,
          child: ExtensionTableSelectionDialog(
            title: LanguageKey.selectOrder.tr,
            orderId: table.orderId,
            selectedTable: table,
          ),
        ),
      );
    }
    if (tableGrouped == null && table.orderId == null) {
      timer = autoRefresh;
      await openTable(table: table, isOpen: false);
      return;
    }
    if (table.description != null || (tableGrouped?.id?.isNotEmpty ?? false)) {
      table = tableGrouped != null
          ? table.copyWith(description: tableGrouped.id)
          : table;
    }
    if (tableExtension == null &&
        hasExtensionOverOne &&
        table.orderId != null) {
      await openTable(table: table, isOpen: false);
      timer = autoRefresh;
      return;
    }
    final extensionIndex = table.extensions?.indexOf(tableExtension ?? '0');
    table = table.copyWith(
      billIndex: extensionIndex != -1 ? extensionIndex : 0,
    );
    final res = await openTable(table: table);
    if (res) {
      final isOtherLoggedIn = await Get.toNamed(
        RoutesName.order,
        arguments: OrderArgumentEntity(
          selectedTable: table,
          selectedSection: selectedSection.value,
        ),
      );
      await getTables();
      if (isOtherLoggedIn != true) await openTable(table: table, isOpen: false);
      timer = autoRefresh;
    }
  }

  Future<bool> openTable({required TableEntity table, bool? isOpen}) async {
    final response = await tableRepo.openTable(
      table: table,
      cashierId: appState.currentUser?.id,
      isOpen: isOpen ?? true,
    );
    return response.fold((l) {
      return false;
    }, (r) {
      return true;
    });
  }

  Color getColorByStatus(String status) {
    final statusColorMap = {
      'A': Colors.orange[200]!,
      'O': Colors.redAccent,
      'B': Colors.amber,
    };
    return statusColorMap[status]!.withOpacity(.5);
  }

  @override
  void onInit() {
    super.onInit();
    userName.value = appState.currentUser?.name ?? '';
    fetchData();
  }

  @override
  void onClose() {
    timer?.cancel();
    super.onClose();
  }

  Future<void> fetchData() async {
    await getSections();
    await getTables();
    timer = autoRefresh;
  }

  Future<void> getSections() async {
    EasyLoading.show();
    final response = await sectionRepo.getSections();
    EasyLoading.dismiss();
    response.fold(
      (l) => AppHelpers.showErrorSnackBar(
        title: LanguageKey.error.tr,
        message: LanguageKey.messageCantGetSections.tr,
      ),
      (r) {
        sections.value = r ?? [];
        if (sections.value.isEmpty) return;
        selectedSection.value = r?.first;
      },
    );
  }

  Future<void> getTables({bool isAutoRefresh = false}) async {
    if (!isAutoRefresh) EasyLoading.show();
    final response = await tableRepo.getTables(id: selectedSection.value?.id);
    await response.fold((l) {
      if (!isAutoRefresh) EasyLoading.dismiss();
      AppHelpers.showErrorSnackBar(
        title: LanguageKey.error.tr,
        message: LanguageKey.messageCantGetTables.tr,
      );
    }, (r) async {
      tables.value = r ?? [];
      tables.refresh();
      if (tables.value.isEmpty) {
        if (!isAutoRefresh) EasyLoading.dismiss();
        return;
      }
      for (int i = 0; i < tables.value.length; i++) {
        if (tables.value.length < i) break;
        await getOrderByTable(index: i, table: tables.value[i]);
      }
      if (!isAutoRefresh) EasyLoading.dismiss();
    });
  }

  Future<void> getOrderByTable({
    required int index,
    required TableEntity table,
  }) async {
    final response = await orderRepo.getOrderIdByTable(table: table);
    response.fold(
      (l) {},
      (r) {
        if (index >= tables.value.length) return;
        tables.value[index] = r ?? table;
        tables.refresh();
      },
    );
  }

  void logout() {
    timer?.cancel();
    Get.offNamed(RoutesName.login);
  }

  Future<void> onResetUser() async {
    EasyLoading.show();
    for (final table in tables.value) {
      await tableRepo.openTable(
        table: table,
        cashierId: appState.currentUser?.id,
        isOpen: false,
      );
    }
    await getTables();
    EasyLoading.dismiss();
  }
}
