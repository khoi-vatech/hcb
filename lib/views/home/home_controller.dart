import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import '../../core/repos/order_repo.dart';
import '../../core/repos/section_repo.dart';
import '../../core/repos/table_repo.dart';
import '../../entities/arguments/order_argument_entity.dart';
import '../../entities/section_entity.dart';
import '../../entities/table_entity.dart';
import '../../utils/app_route.dart';
import '../../utils/app_state.dart';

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

  void onRefresh() {
    fetchData();
  }

  void selectSession(SectionEntity? value) {
    selectedSection.value = value!;
    getTables();
  }

  Future<void> selectTable(int index) async {
    final table = tables.value[index];
    if (table.openBy != null && table.openBy!.isNotEmpty) {
      final tableOpenedBy = table.openBy!;
      if (!Get.isSnackbarOpen) {
        Get.snackbar(
          'Warning',
          'Table is opened by $tableOpenedBy',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.yellow,
        );
      }
      return;
    }
    final res = await openTable(table: table);

    if (res) {
      final isOrdered = await Get.toNamed(
        RoutesName.order,
        arguments: OrderArgumentEntity(selectedTable: table),
      );
      await openTable(table: table, isOpen: false);
      if (isOrdered == true) await getTables();
    }
  }

  Future<bool> openTable({required TableEntity table, bool? isOpen}) async {
    final response = await tableRepo.openTable(
        table: table,
        cashierId: appState.currentUser?.id,
        isOpen: isOpen ?? true);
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

  Future<void> fetchData() async {
    await getSections();
    await getTables();
  }

  Future<void> getSections() async {
    EasyLoading.show();
    final response = await sectionRepo.getSections();
    EasyLoading.dismiss();
    response.fold(
      (l) => Get.snackbar('Error', 'Cannot get Sections'),
      (r) {
        sections.value = r ?? [];
        if (sections.value.isEmpty) return;
        selectedSection.value = r?.first;
      },
    );
  }

  Future<void> getTables() async {
    EasyLoading.show();
    final response = await tableRepo.getTables(id: selectedSection.value?.id);
    response.fold((l) {
      Get.snackbar('Error', 'Cannot get Tables ');
      EasyLoading.dismiss();
    }, (r) async {
      tables.value = r ?? [];
      tables.refresh();
      if (tables.value.isEmpty) {
        EasyLoading.dismiss();
        return;
      }
      for (int i = 0; i < tables.value.length; i++) {
        await getOrderByTable(index: i, table: tables.value[i]);
      }
      EasyLoading.dismiss();
    });
  }

  Future<void> getOrderByTable(
      {required int index, required TableEntity table}) async {
    final response = await orderRepo.getOrderIdByTable(table: table);
    response.fold(
      (l) {},
      (r) {
        tables.value[index] = r ?? table;
        tables.refresh();
      },
    );
  }

  void logout() {
    Get.offNamed(RoutesName.login);
  }
}
