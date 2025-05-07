import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:order/views/order/dialogs/quantity_price_selection_dialog.dart';
import 'package:order/views/order/dialogs/summary_order_dialog.dart';
import '../../common_widgets/data_model_widget.dart';
import '../../common_widgets/dialogs/section_table_selection_dialog.dart';
import '../../core/log.dart';
import '../../core/repos/local_storage_repo.dart';
import '../../core/repos/menu_repo.dart';
import '../../core/repos/order_repo.dart';
import '../../core/repos/remark_repo.dart';
import '../../core/repos/section_repo.dart';
import '../../core/repos/table_repo.dart';
import '../../entities/arguments/order_argument_entity.dart';
import '../../entities/combo_entity.dart';
import '../../entities/dto/requests/moved_table_request_dto.dart';
import '../../entities/dto/requests/order_send_request_dto.dart';
import '../../entities/menu_entity.dart';
import '../../entities/modifier_item_entity.dart';
import '../../entities/order_entity.dart';
import '../../entities/remark_entity.dart';
import '../../entities/section_entity.dart';
import '../../entities/sub_menu_entity.dart';
import '../../entities/table_entity.dart';
import '../../language/language.dart';
import '../../utils/app_constants.dart';
import '../../utils/app_enum.dart';
import '../../utils/app_extensions.dart';
import '../../utils/app_helpers.dart';
import '../../utils/app_state.dart';
import 'dialogs/edit_modifiers_dialog.dart';
import 'dialogs/person_input_dialog.dart';
import 'dialogs/quantity_input_dialog.dart';
import 'dialogs/total_price_dialog.dart';

class OrderController extends GetxController with WidgetsBindingObserver {
  ExpansionTileController expansionTileController = ExpansionTileController();
  GlobalKey<AnimatedListState>? animatedListKey;

  final MenuRepo menuRepo;
  final OrderRepo orderRepo;
  final RemarkRepo remarkRepo;
  final TableRepo tableRepo;
  final SectionRepo sectionRepo;
  final LocalStorageRepo localStorageRepo;
  final AppState appState;

  Rxn<TableEntity> selectedTable = Rxn();
  Rxn<SectionEntity> selectedSection = Rxn();
  Rx<List<MenuEntity>> menus = Rx<List<MenuEntity>>([]);
  Rx<List<SubMenuEntity>> subMenus = Rx<List<SubMenuEntity>>([]);
  Rx<List<SubMenuEntity>> searchedSubMenus = Rx<List<SubMenuEntity>>([]);
  Rxn<MenuEntity> selectedMenu = Rxn();
  Rx<List<OrderEntity>> oldOrderItems = Rx<List<OrderEntity>>([]);
  Rx<List<OrderEntity>> orderItems = Rx<List<OrderEntity>>([]);
  Rx<List<RemarkEntity>> remarks = Rx<List<RemarkEntity>>([]);
  Rx<int> selectedOrderIndex = (-1).obs;
  Rx<List<int>> highlightedIndexes = Rx<List<int>>([]);
  RxInt persons = (0).obs;
  RxInt maxSeqNo = (1).obs;
  RxInt maxOldOrderSeqNo = (1).obs;
  List<DataModelWidget> headerDataModelWidgets = [
    ...HeaderOrderTable.dataModels.map(
      (dataModel) => DataModelWidget(dataModel: dataModel),
    ),
  ];
  Timer? debounce;
  SearchController searchController = SearchController();
  AppLifecycleState appLifecycleState = AppLifecycleState.resumed;

  ScrollController? verticalScrollController;
  ScrollController? horizontalScrollController;
  TextEditingController remarkController = TextEditingController();
  FocusNode focusNode = FocusNode();

  bool get canBack {
    if (oldOrderItems.value.isNotEmpty) {
      if (selectedTable.value
                  ?.seatQuantities?[selectedTable.value!.billIndex ?? 0] !=
              persons.value ||
          orderItems.value.isNotEmpty) {
        return false;
      }
      return true;
    }
    if (orderItems.value.isEmpty) return true;
    return false;
  }

  String get getExtNo {
    if (selectedTable.value == null) return '';
    if ((selectedTable.value?.extensions?.isEmpty ?? true) ||
        selectedTable.value?.billIndex == null) {
      return '0';
    } else {
      return selectedTable.value!.extensions![selectedTable.value!.billIndex!];
    }
  }

  OrderController({
    required this.menuRepo,
    required this.orderRepo,
    required this.remarkRepo,
    required this.tableRepo,
    required this.sectionRepo,
    required this.localStorageRepo,
    required this.appState,
  });

  Future<void> onPop() async {
    if (canBack) {
      Get.back(result: false);
      return;
    }
    final res = await AppHelpers.showConfirmDialog(
      iconPadding: const EdgeInsets.only(top: 16, bottom: 8),
      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16),
      icon: const Icon(Icons.warning, color: Colors.amber, size: 40),
      content: Text(
        LanguageKey.messageNewOrderNotSave.tr,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 16),
      ),
    );
    if (res == true) {
      Future.value(
        deleteAllOrder,
      ).then((_) {
        Get.back(result: false);
      });
    }
  }

  @override
  Future<void> didChangeAppLifecycleState(AppLifecycleState state) async {
    super.didChangeAppLifecycleState(state);
    bool isOpened = false;
    if (selectedSection.value == null) {
      isOpened = false;
    }
    if (selectedSection.value != null) {
      final response = await tableRepo.getTables(id: selectedSection.value?.id);
      response.fold((l) {}, (r) {
        if ((r?.isNotEmpty ?? false) &&
            r!.firstWhereOrNull((table) {
                  return (table.id == selectedTable.value?.id &&
                      (table.openBy?.isNotEmpty ?? false));
                }) !=
                null) {
          isOpened = true;
        }
      });
    }
    if (state == AppLifecycleState.resumed) {
      if (isOpened) {
        Get.back(result: true);
        return;
      } else {
        await tableRepo.openTable(
          table: selectedTable.value,
          cashierId: appState.currentUser?.id,
        );
      }
    } else if (state == AppLifecycleState.paused) {
      if (isOpened) {
        await tableRepo.openTable(
          table: selectedTable.value,
          cashierId: appState.currentUser?.id,
          isOpen: false,
        );
      }
    } else if (state == AppLifecycleState.inactive) {
      if (isOpened && appLifecycleState != AppLifecycleState.hidden) {
        await tableRepo.openTable(
          table: selectedTable.value,
          cashierId: appState.currentUser?.id,
          isOpen: false,
        );
      }
    }
    appLifecycleState = state;
  }

  void showOrderPriceDialog() {
    acturalTotalPrice;
    Get.dialog(
      TotalPriceDialog(
        totalPriceWithoutTax: totalPrice,
        taxAmount: totalTaxAmount,
        totalPriceWithTax: acturalTotalPrice,
      ),
    );
  }

  void showSummaryOrdersDialog() {
    acturalTotalPrice;
    Get.dialog(
      SummaryOrderDialog(
        taxAmount: totalTaxAmount,
        totalPriceWithTax: acturalTotalPriceOldOrder,
        orders: oldOrderItems.value,
      ),
    );
  }

  @override
  Future<void> onInit() async {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
    animatedListKey = GlobalKey<AnimatedListState>();
    verticalScrollController = ScrollController();
    horizontalScrollController = ScrollController();
    if (Get.arguments is! OrderArgumentEntity) return;
    selectedTable.value = (Get.arguments as OrderArgumentEntity).selectedTable;
    selectedSection.value =
        (Get.arguments as OrderArgumentEntity).selectedSection;
    persons.value = (selectedTable.value?.seatQuantities?.isEmpty ?? true) ||
            selectedTable.value?.billIndex == null
        ? 0
        : (selectedTable
                .value?.seatQuantities?[selectedTable.value?.billIndex ?? 0]) ??
            0;
    if (selectedTable.value?.orderId?.isEmpty ?? true) {
      getNewOrderId();
    }
    if (persons.value == 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) => onSelectedPersons());
    }
    fetchData();
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }

  @override
  void onReady() {
    super.onReady();
    if (Get.arguments is! OrderArgumentEntity) {
      Get.back();
    }
  }

  void onRefresh() {
    fetchData();
  }

  void scrollToRemark() {
    if (horizontalScrollController?.position.pixels !=
        HeaderOrderTable.instructionPosition) {
      horizontalScrollController?.animateTo(
        HeaderOrderTable.instructionPosition,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    }
  }

  void scrollToBottom() {
    verticalScrollController?.animateTo(
      verticalScrollController!.position.maxScrollExtent,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
    );
  }

  Future<void> scrollToIndex({required int index}) async {
    // double offset = calculateOffsetOfIndex(index: index);
    // await verticalScrollController?.animateTo(
    //   offset,
    //   duration: const Duration(milliseconds: 300),
    //   curve: Curves.easeOutBack,
    // );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (GlobalObjectKey(orderItems.value[index].hashCode).currentContext !=
          null) {
        final context =
            GlobalObjectKey(orderItems.value[index].hashCode).currentContext!;
        if (context.mounted) {
          Scrollable.ensureVisible(
            context,
            alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutBack,
          );
        }
      }
    });
  }

  void highlightIndex(int index) {
    highlightedIndexes.value.add(index);
    highlightedIndexes.refresh();
    Future.delayed(const Duration(milliseconds: 800)).then((_) {
      highlightedIndexes.value.remove(index);
      highlightedIndexes.refresh();
      orderItems.refresh();
    });
  }

  double calculateOffsetOfIndex({required int index}) {
    double offset = calculateOldOrderHeight;
    if (index == 0 || index == 1) {
      if (index == 1) {
        offset += (8 + orderItems.value[0].heightWidget);
      }
    } else {
      offset += 8 +
          List.generate(
            index,
            (i) => orderItems.value[i].heightWidget,
          ).reduce(
            (value, element) => value + element + 8,
          );
    }
    return offset;
  }

  double get calculateOldOrderHeight {
    double offset = 0;
    if (oldOrderItems.value.isEmpty) return offset;

    if (oldOrderItems.value.length == 1) {
      offset += (9 + orderItems.value[0].heightWidget);
    } else {
      offset += 9 +
          List.generate(
            oldOrderItems.value.length,
            (i) => oldOrderItems.value[i].heightWidget,
          ).reduce(
            (value, element) => value + element + 8,
          );
    }
    return offset;
  }

  Future<void> selectMenu(MenuEntity? value) async {
    focusNode.unfocus();
    if (selectedMenu.value != value) {
      selectedMenu.value = value;
      expansionTileController.expand();
      await getSubMenus();
    } else {
      selectedMenu.value = null;
      expansionTileController.collapse();
      subMenus.value = [];
    }
    menus.refresh();
  }

  Future<void> increaseOrderQuantity(
      {bool isHighlightAndScroll = true, int? i, int? quantity}) async {
    if (selectedOrderIndex.value == -1 && i == null) return;
    final index = i ?? selectedOrderIndex.value;
    if (isHighlightAndScroll) await scrollToIndex(index: index);
    if (isHighlightAndScroll) highlightIndex(index);
    orderItems.value[index] = orderItems.value[index].copyWith(
      quantity: orderItems.value[index].quantity == null
          ? quantity ?? 1
          : orderItems.value[index].quantity! + (quantity ?? 1),
    );
    orderItems.refresh();
  }

  Future<void> decreaseOrderQuantity({bool isHighlightAndScroll = true}) async {
    if (selectedOrderIndex.value == -1) return;
    final index = selectedOrderIndex.value;
    if (orderItems.value[index].quantity == 1) {
      orderItems.value.removeAt(index);
      if (orderItems.value.isEmpty) {
        selectedOrderIndex.value = -1;
      }
      if (orderItems.value.length <= selectedOrderIndex.value) {
        selectedOrderIndex.value = orderItems.value.length - 1;
      }
      remapOrdersSeqNo();
      orderItems.refresh();
      animatedListKey?.currentState
          ?.removeItem(index, (context, animation) => const SizedBox());
    } else {
      if (isHighlightAndScroll) await scrollToIndex(index: index);
      if (isHighlightAndScroll) highlightIndex(index);
      orderItems.value[index] = orderItems.value[index].copyWith(
        quantity: orderItems.value[index].quantity == null
            ? 1
            : orderItems.value[index].quantity! - 1,
      );
    }
    orderItems.refresh();
  }

  void deleteOrder() {
    if (selectedOrderIndex.value == -1) return;
    final index = selectedOrderIndex.value;
    orderItems.value.removeAt(index);
    if (orderItems.value.isEmpty) {
      selectedOrderIndex.value = -1;
    }
    if (orderItems.value.length <= selectedOrderIndex.value) {
      selectedOrderIndex.value = orderItems.value.length - 1;
    }
    maxSeqNo.value = maxOldOrderSeqNo.value;
    remapOrdersSeqNo();
    orderItems.refresh();
    animatedListKey?.currentState
        ?.removeItem(index, (context, animation) => const SizedBox());
  }

  void deleteAllOrder() {
    if (orderItems.value.isEmpty) return;
    orderItems.value.clear();
    animatedListKey?.currentState?.removeAllItems((context, index) {
      return const SizedBox();
    });
    orderItems.refresh();
    remarks.value.clear();
    remarks.refresh();
    selectedOrderIndex.value = -1;
    maxSeqNo.value = 1;
    maxOldOrderSeqNo.value = 1;
  }

  List<int> findOrderIndex(SubMenuEntity item) {
    List<int> indexes = [];
    for (int i = 0; i < orderItems.value.length; ++i) {
      if (orderItems.value[i].subMenuEntity?.id == item.id) {
        indexes.add(i);
      }
    }
    return indexes;
  }

  void selectOrder({int? index}) {
    focusNode.unfocus();
    if (selectedOrderIndex.value == index) {
      selectedOrderIndex.value = -1;
      orderItems.refresh();
      remarks.value = [];
      remarks.refresh();
      return;
    }
    selectedOrderIndex.value = index ?? -1;
    if (selectedOrderIndex.value == -1) {
      remarkController.text = '';
      orderItems.refresh();
      remarks.value = [];
      remarks.refresh();
      return;
    }
    getRemarks();
    remarkController.text =
        orderItems.value[selectedOrderIndex.value].subMenuEntity?.remark ?? '';
    orderItems.refresh();
  }

  void onSelectedRemark(RemarkEntity remark) {
    final text = remarkController.text;
    remarkController.text =
        '$text${text.isEmpty || text[text.length - 1] == ';' ? '' : ';'}${remark.name ?? ''}';
    onChangedRemark(remarkController.text);
  }

  Future<void> onSelectedPersons() async {
    final int? res = await Get.dialog(
      barrierDismissible: false,
      GestureDetector(
        onTap: FocusScope.of(Get.context!).unfocus,
        child: PopScope(
          canPop: false,
          child: PersonInputDialog(quantity: persons.value),
        ),
      ),
    );
    if (res != persons.value && res != null) {
      persons.value = res;
    }
  }

  void onChangedRemark(String value) {
    if (selectedOrderIndex.value == -1) return;
    scrollToRemark();
    final subMenuEntity =
        orderItems.value[selectedOrderIndex.value].subMenuEntity;
    orderItems.value[selectedOrderIndex.value] =
        orderItems.value[selectedOrderIndex.value].copyWith(
            subMenuEntity: subMenuEntity?.copyWith(
      remark: value,
    ));
    orderItems.refresh();
  }

  int get acturalTotalPriceOldOrder {
    double totalPrice = 0;
    for (OrderEntity order in oldOrderItems.value) {
      if (order.isCanceled) continue;
      totalPrice += order.acturalTotal;
    }
    return totalPrice.ceil();
  }

  int get acturalTotalPrice {
    double totalPrice = 0;
    for (OrderEntity order in oldOrderItems.value) {
      if (order.isCanceled) continue;
      totalPrice += order.acturalTotal;
    }
    for (OrderEntity order in orderItems.value) {
      totalPrice += order.acturalTotal;
    }
    return totalPrice.ceil();
  }

  int get totalPrice {
    double totalPrice = 0;
    for (OrderEntity order in oldOrderItems.value) {
      if (order.isCanceled) continue;
      totalPrice += order.totalPrice;
    }
    for (OrderEntity order in orderItems.value) {
      totalPrice += order.totalPrice;
    }
    return totalPrice.ceil();
  }

  int get totalTaxAmount {
    double totalTaxAmount = 0;
    for (OrderEntity order in oldOrderItems.value) {
      if (order.isCanceled) continue;
      totalTaxAmount += order.totalTaxAmount;
    }
    for (OrderEntity order in orderItems.value) {
      totalTaxAmount += order.totalTaxAmount;
    }
    return totalTaxAmount.ceil();
  }

  void addOrder({
    required SubMenuEntity newItem,
    int quantity = 1,
    required List<int> indexes,
  }) {
    if (indexes.isNotEmpty) {
      for (int index in indexes) {
        final subItemInOrder = orderItems.value[index].subMenuEntity;
        final isCombo = (subItemInOrder?.isCombo ?? false);
        final isOpen = (subItemInOrder?.isOpen ?? false);
        if (!isCombo && !isOpen) {
          increaseOrderQuantity(i: index, quantity: quantity);
          return;
        }
      }
    }
    if (newItem.isCombo) {
      newItem.combos?.forEach((combo) {});
    }
    final res = remapOrderSeqNo(
      OrderEntity(subMenuEntity: newItem, quantity: quantity),
      maxSeqNo.value,
    );
    final result = (order: res.$1, seqNo: res.$2);
    maxSeqNo.value = result.seqNo;
    final order = result.order;
    orderItems.value.add(order);
    orderItems.refresh();
    Future.delayed(const Duration(milliseconds: 100))
        .then((_) => scrollToBottom());
    animatedListKey?.currentState?.insertItem(orderItems.value.length - 1);
  }

  Future<SubMenuEntity?> editModifiers({
    required List<ComboEntity> combos,
    required SubMenuEntity newItem,
    int quantity = 1,
  }) async {
    if (combos.isEmpty) return newItem;
    bool hasModifiers = false;
    for (var combo in combos) {
      if ((combo.modifierId?.isNotEmpty ?? false) &&
          (combo.modifiers?.isNotEmpty ?? false)) {
        hasModifiers = true;
        break;
      }
    }
    newItem = newItem.copyWith(
      combos: combos
          .map((combo) =>
              combo.copyWith(quantity: (combo.quantity ?? 0) * quantity))
          .toList(),
    );
    if (hasModifiers) {
      final result = await Get.dialog(
        barrierDismissible: false,
        EditModifiersDialog(
          orderName: newItem.name ?? '',
          combos: newItem.combos!,
          quantity: quantity,
          onEditModifiers: (List<ComboEntity> newCombos) {
            newItem = newItem.copyWith(combos: newCombos);
          },
        ),
      );
      if (result == false || result == null) return null;
    }
    return newItem;
  }

  Future<void> moveTable() async {
    final TableEntity? movedTable = await Get.dialog(
      barrierDismissible: false,
      PopScope(
        canPop: false,
        child: SectionTableSelectionDialog(
          title: LanguageKey.moveTable.tr,
          sectionRepo: sectionRepo,
          tableRepo: tableRepo,
          orderRepo: orderRepo,
        ),
      ),
    );
    if (movedTable == null) return;
    if (movedTable.openBy?.isNotEmpty ?? false) {
      AppHelpers.showWarningSnackBar(
        title: LanguageKey.warning.tr,
        message: LanguageKey.messageTableOpenByParams.trParams({
          'openBy': movedTable.openBy!,
        }),
      );
      return;
    }
    final posOrder = selectedTable.value!.posOrder ??
        (await localStorageRepo.getConfig())?.posId ??
        '';
    EasyLoading.show();
    final response = await tableRepo.moveTable(
      request: MovedTableRequestDto(
        cashierId: appState.currentUser?.id,
        currTable: selectedTable.value?.id,
        currTableGroup: selectedTable.value?.description,
        moveTable: movedTable.id,
        extNo: getExtNo,
        orderNo: selectedTable.value?.orderId,
        posNo: posOrder,
        splited: oldOrderItems.value.isNotEmpty
            ? oldOrderItems.value.first.splited ?? '0'
            : '0',
      ),
    );
    EasyLoading.dismiss();
    response.fold(
      (l) {
        AppHelpers.showErrorSnackBar(
          title: LanguageKey.error.tr,
          message: LanguageKey.messageCantMoveTable.tr,
        );
      },
      (r) {
        if (r == false) {
          AppHelpers.showErrorSnackBar(
            title: LanguageKey.error.tr,
            message: LanguageKey.messageCantMoveTable.tr,
          );
          return;
        }
        Get.back(result: true);
      },
    );
  }

  String toStringData() {
    List<Map<String, String>> orderItemsList = [];
    orderItems.value.map((order) => order.toListStringOrder).forEach((e) {
      orderItemsList.addAll(e);
    });
    logger.d(orderItemsList.map((e) => e.values.join('_|_')).join('*V#A*'));
    return orderItemsList.map((e) => e.values.join('_|_')).join('*V#A*');
  }

  String toStringDataChecking() {
    List<Map<String, String>> orderItemsList = [];
    orderItems.value
        .map((order) => order.toListStringOrderChecking)
        .forEach((e) {
      orderItemsList.addAll(e);
    });
    logger.d(orderItemsList.map((e) => e.values.join('_|_')).join('*V#A*'));
    return orderItemsList.map((e) => e.values.join('_|_')).join('*V#A*');
  }

  void remapOldOrdersSeqNo() {
    for (var order in oldOrderItems.value) {
      final res = (remapOrderSeqNo(order, maxSeqNo.value));
      final result = (order: res.$1, seqNo: res.$2);
      maxSeqNo.value = result.seqNo;
    }
    maxOldOrderSeqNo.value = maxSeqNo.value;
  }

  void remapOrdersSeqNo() {
    maxSeqNo.value = maxOldOrderSeqNo.value;
    for (var order in orderItems.value) {
      final res = (remapOrderSeqNo(order, maxSeqNo.value));
      final result = (order: res.$1, seqNo: res.$2);
      orderItems.value[orderItems.value.indexOf(order)] = result.order;
      maxSeqNo.value = result.seqNo;
    }
  }

  (OrderEntity, int) remapOrderSeqNo(OrderEntity order, int nextSeqNo) {
    int seqNo = nextSeqNo;
    SubMenuEntity? subMenuEntity = order.subMenuEntity;
    subMenuEntity = subMenuEntity?.copyWith(seqNo: seqNo);
    seqNo++;
    if (subMenuEntity?.combos?.isEmpty ?? true) {
      return (order.copyWith(subMenuEntity: subMenuEntity), seqNo++);
    }
    List<ComboEntity>? combos = [];
    subMenuEntity?.combos?.forEach((combo) {
      ComboEntity newCombo = combo.copyWith(seqNo: seqNo);
      seqNo++;
      bool emptyModifiers = true;
      // If combo has modifiers
      if (combo.modifiers?.isNotEmpty ?? false) {
        List<ModifierItemEntity>? modifiers = [];
        combo.modifiers?.forEach((modifier) {
          if (modifier.quantity != 0 && modifier.quantity != null) {
            if (newCombo.seqNo != null && emptyModifiers) {
              newCombo = newCombo.copyWith(seqNo: null);
              seqNo--;
              emptyModifiers = false;
            }
            final newModifier = modifier.copyWith(seqNo: seqNo);
            ++seqNo;
            modifiers.add(newModifier);
          }
        });
        newCombo = newCombo.copyWith(modifiers: modifiers);
      }
      combos.add(newCombo);
    });
    subMenuEntity = subMenuEntity?.copyWith(combos: combos);
    return (order.copyWith(subMenuEntity: subMenuEntity), seqNo++);
  }

  Future<void> fetchData() async {
    await getOrder();
    remapOldOrdersSeqNo();
    await getMenus();
  }

  Future<void> getMenus() async {
    EasyLoading.show();
    final response = await menuRepo.getMenus();
    EasyLoading.dismiss();
    response.fold(
      (l) => AppHelpers.showErrorSnackBar(
        title: LanguageKey.error.tr,
        message: LanguageKey.messageCantGetMenus.tr,
      ),
      (r) {
        menus.value = r ?? [];
        if (menus.value.isEmpty) return;
      },
    );
  }

  Future<void> getSubMenus() async {
    if (selectedMenu.value?.id?.isEmpty ?? true) return;
    final response = await menuRepo.getSubMenus(
      menuId: selectedMenu.value?.id ?? '',
    );
    response.fold(
      (l) => AppHelpers.showErrorSnackBar(
        title: LanguageKey.error.tr,
        message: LanguageKey.messageCantGetSubMenus.tr,
      ),
      (r) {
        subMenus.value = r ?? [];
        subMenus.refresh();
        Scrollable.ensureVisible(
          GlobalObjectKey(selectedMenu.value!.hashCode).currentContext!,
          alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
        );
      },
    );
  }

  Future<void> onLongPressedSubMenu(SubMenuEntity item) async {
    int? quantity = 1;
    ({int quantity, SubMenuEntity subMenu})? result = await Get.dialog(
      PopScope(
        canPop: false,
        child: QuantityInputDialog(
          quantity: quantity,
          subMenuEntity: item,
          remarks: (_) async => [],
        ),
      ),
      barrierDismissible: false,
    );
    quantity = result?.quantity;
    if (quantity == null) return;
    await selectSubMenu(item, quantity: quantity);
  }

  Future<void> onLongPressedOrder(int index) async {
    int? quantity = orderItems.value[index].quantity;
    ({int quantity, SubMenuEntity subMenu})? result = await Get.dialog(
      PopScope(
        canPop: false,
        child: QuantityInputDialog(
          quantity: quantity ?? 1,
          subMenuEntity:
              orderItems.value[index].subMenuEntity ?? SubMenuEntity(),
          remarks: (id) async {
            return await getRemarksForModifier(id);
          },
        ),
      ),
      barrierDismissible: false,
    );
    quantity = result?.quantity;
    if (quantity == null) return;
    SubMenuEntity newSubMenu = result?.subMenu ?? SubMenuEntity();
    if (newSubMenu.isCombo) {
      final newCombos = newSubMenu.combos?.map((combo) {
        if (combo.modifiers?.isEmpty ?? true) {
          return combo.copyWith(
              quantity: ((combo.quantity ?? 0) == 0 ? 0 : 1) * quantity!);
        }
        final modifiers = combo.modifiers?.map((modifier) {
          return modifier.copyWith(
            quantity: (((modifier.quantity ?? 0) == 0 ? 0 : 1) * quantity!)
                .toDouble(),
          );
        }).toList();
        return combo.copyWith(modifiers: modifiers);
      }).toList();
      newSubMenu = newSubMenu.copyWith(combos: newCombos);
    }

    orderItems.value[index] = orderItems.value[index].copyWith(
      quantity: quantity,
      subMenuEntity: newSubMenu,
    );
    orderItems.refresh();
  }

  Future<void> selectSubMenu(SubMenuEntity subMenuItem,
      {int quantity = 1}) async {
    SubMenuEntity newItem =
        (await getSubMenuDetail(subMenuItem)) ?? subMenuItem;
    List<ComboEntity>? combos = await getCombos(newItem);
    SubMenuEntity? item = (combos?.isEmpty ?? true)
        ? null
        : await editModifiers(
            combos: combos!, newItem: newItem, quantity: quantity);
    if (item == null && (combos?.isNotEmpty ?? false)) return;
    if (item != null) {
      List<ComboEntity> newCombos = [];
      for (int i = 0; i < (item.combos?.length ?? 0); ++i) {
        if (item.combos?[i] != null && !(item.combos![i].isModifiersEmpty)) {
          newCombos.add(item.combos![i]);
        }
      }
      item = item.copyWith(combos: newCombos);
      newItem = item;
    }
    ({int quantity, int price})? quantityPrice;
    if (newItem.isOpen) {
      quantityPrice = await Get.dialog(
        QuantityPriceSelectionDialog(),
        barrierDismissible: false,
      );
      if (quantityPrice == null) return;
      newItem = newItem.copyWith(
        price: quantityPrice.price.toDouble(),
      );
    }
    addOrder(
      newItem: newItem,
      indexes: findOrderIndex(newItem),
      quantity: quantityPrice?.quantity ?? quantity,
    );
  }

  Future<SubMenuEntity?> getSubMenuDetail(SubMenuEntity item) async {
    if (appState.subMenus[item.id] != null) return appState.subMenus[item.id];
    EasyLoading.show();
    final response = await menuRepo.getSubMenuForSubMenu(subMenu: item);
    EasyLoading.dismiss();
    return response.fold(
      (l) {
        AppHelpers.showErrorSnackBar(
          title: LanguageKey.error.tr,
          message: LanguageKey.messageCantGetSubMenuDetail.tr,
        );
        return null;
      },
      (r) {
        if (r?.id?.isEmpty ?? true) return null;
        appState.subMenus.addEntries([MapEntry(r!.id!, r)]);
        return r;
      },
    );
  }

  Future<List<ComboEntity>?> getCombos(SubMenuEntity item) async {
    if (!item.isCombo) return null;
    EasyLoading.show();
    final response = await menuRepo.getCombo(subMenu: item);
    return response.fold(
      (l) {
        EasyLoading.dismiss();
        AppHelpers.showErrorSnackBar(
          title: LanguageKey.error.tr,
          message: LanguageKey.messageCantGetCombos.tr,
        );
        return null;
      },
      (r) async {
        List<ComboEntity> newComboList = [];
        for (ComboEntity combo in r ?? []) {
          final newCombo = await getComboDetail(combo);
          if (newCombo != null) newComboList.add(newCombo);
        }
        final newList = newComboList
            .map(
              (e) async => e.copyWith(
                modifiers: (e.modifierId?.isNotEmpty ?? false)
                    ? (await getModifiers(e))
                    : null,
              ),
            )
            .toList();

        final comboList = await Future.wait(newList);
        EasyLoading.dismiss();
        return comboList;
      },
    );
  }

  Future<ComboEntity?> getComboDetail(ComboEntity item) async {
    if (!EasyLoading.isShow) EasyLoading.show();
    final response = await menuRepo.getSubMenuForCombo(combo: item);
    return response.fold(
      (l) {
        EasyLoading.dismiss();
        return null;
      },
      (r) {
        if (r?.id?.isEmpty ?? true) {
          EasyLoading.dismiss();
          return null;
        }
        return r;
      },
    );
  }

  Future<List<ModifierItemEntity>?> getModifiers(ComboEntity item) async {
    if (item.id?.isEmpty ?? true) {
      EasyLoading.dismiss();
      return null;
    }
    if (!EasyLoading.isShow) EasyLoading.show();
    final response = await menuRepo.getModifiers(combo: item);
    return response.fold(
      (l) {
        EasyLoading.dismiss();
        AppHelpers.showErrorSnackBar(
          title: LanguageKey.error.tr,
          message: LanguageKey.messageCantGetModifiers.tr,
        );
        return null;
      },
      (r) async {
        List<ModifierItemEntity> newModifierList = [];
        if (r?.isNotEmpty ?? false) {
          for (ModifierItemEntity modifier in r!) {
            final newModifier = await getModifierDetail(modifier);
            if (newModifier != null) newModifierList.add(newModifier);
          }
        }
        return r != null ? newModifierList : null;
      },
    );
  }

  Future<ModifierItemEntity?> getModifierDetail(ModifierItemEntity item) async {
    if (!EasyLoading.isShow) EasyLoading.show();
    final response = await menuRepo.getSubMenuForModifier(modifier: item);
    EasyLoading.dismiss();
    return response.fold(
      (l) {
        EasyLoading.dismiss();
        return null;
      },
      (r) {
        EasyLoading.dismiss();
        if (r?.id?.isEmpty ?? true) return null;
        return r;
      },
    );
  }

  Future<void> getOrder() async {
    if (selectedTable.value == null ||
        (selectedTable.value?.orderId?.isEmpty ?? true)) return;
    final posOrder = selectedTable.value!.posOrder ??
        (await localStorageRepo.getConfig())?.posId ??
        '';
    EasyLoading.show();
    final response = await orderRepo.getOrders(
      table: selectedTable.value!
          .copyWith(posOrder: posOrder, extensions: [getExtNo]),
    );
    EasyLoading.dismiss();
    response.fold((l) {
      AppHelpers.showErrorSnackBar(
        title: LanguageKey.error.tr,
        message: LanguageKey.messageCantGetOrders.tr,
      );
    }, (r) {
      EasyLoading.dismiss();
      oldOrderItems.value = r ?? [];
      oldOrderItems.refresh();
    });
  }

  String get orderLoadTypeString => (oldOrderItems.value.isEmpty)
      ? OrderLoadType.newOrder.getName
      : OrderLoadType.editOrder.getName;

  Future<bool> checkOrder() async {
    EasyLoading.show();
    final response =
        await orderRepo.checkOrder(orderString: toStringDataChecking());
    EasyLoading.dismiss();
    return response.fold((l) {
      AppHelpers.showErrorSnackBar(
        title: LanguageKey.error.tr,
        message: LanguageKey.messageCheckOrder.tr,
      );
      return false;
    }, (r) {
      if (r.isEmpty) return true;
      AppHelpers.showErrorSnackBar(
        title: LanguageKey.error.tr,
        message: r,
      );
      return false;
    });
  }

  Future<void> sendOrder() async {
    if (selectedTable.value == null ||
        (selectedTable.value?.orderId?.isEmpty ?? true)) {
      return;
    }
    final isResend = oldOrderItems.value.isNotEmpty && orderItems.value.isEmpty;
    if (isResend) {
      final res = await AppHelpers.showConfirmDialog(
        title: LanguageKey.titleResendOrder.tr,
        content: Text(
          LanguageKey.messageResendOrder.tr,
          style: const TextStyle(fontSize: 16),
        ),
      );
      if (res == false) return;
    }
    if (await checkOrder() == false) return;
    EasyLoading.show();
    final response = await orderRepo.sendOrder(
      orderSendRequestDto: OrderSendRequestDto(
        dataTableString: toStringData(),
        sendNewOrder: isResend ? '0' : '1',
        reSendOrder: isResend ? '1' : '0',
        typeLoad: orderLoadTypeString,
        posNo: selectedTable.value?.posOrder ??
            (await localStorageRepo.getConfig())?.posId ??
            '',
        orderNo: selectedTable.value?.orderId ?? '0',
        extNo: getExtNo,
        splited: oldOrderItems.value.isNotEmpty
            ? oldOrderItems.value.first.splited ?? '0'
            : '0',
        currTable: selectedTable.value?.id ?? '',
        posBizDate: DateTime.now().toPosString,
        currTableGroup: selectedTable.value?.description,
        noOfPerson: persons.value.toString(),
        salesCode: selectedTable.value?.salesCode ?? '',
        cashierId: appState.currentUser?.id ?? '',
        cashierName: appState.currentUser?.name ?? '',
      ),
    );
    EasyLoading.dismiss();
    response.fold((l) {
      if (l.code != 0 && (l.code != 1 || l.code != 2 || l.code != 9)) {
        AppHelpers.showErrorSnackBar(
          title: LanguageKey.error.tr,
          message: l.message.toString(),
        );
        return;
      }
      AppHelpers.showErrorSnackBar(
        title: LanguageKey.error.tr,
        message: LanguageKey.messageCantSendOrders.tr,
      );
    }, (r) async {
      if ((r?.length ?? 0) < 2) return;
      if (r?.first != '0') {
        AppHelpers.showErrorSnackBar(
          title: LanguageKey.error.tr,
          message: r?[1],
        );
        return;
      }
      deleteAllOrder();
      if (selectedTable.value?.seatQuantities == null ||
          selectedTable.value?.seatQuantities?.length == 1) {
        selectedTable.value = selectedTable.value?.copyWith(
          seatQuantities: [persons.value],
        );
      }
      await getOrder();
      remapOldOrdersSeqNo();
      await Future.delayed(const Duration(milliseconds: 100))
          .then((_) => scrollToBottom());
      await getSubMenus();
    });
  }

  Future<void> getNewOrderId() async {
    EasyLoading.show();
    final response = await orderRepo.getNewOrderId(
      posId: (await localStorageRepo.getConfig())?.posId,
    );
    EasyLoading.dismiss();
    response.fold((l) {
      AppHelpers.showErrorSnackBar(
        title: LanguageKey.error.tr,
        message: LanguageKey.messageCantGetNewOrderId.tr,
      );
    }, (r) {
      selectedTable.value = selectedTable.value?.copyWith(orderId: r);
    });
  }

  Future<void> getRemarks() async {
    if (orderItems.value[selectedOrderIndex.value].subMenuEntity?.id?.isEmpty ??
        true) {
      return;
    }
    final response = await remarkRepo.getRemarks(
      subMenuId:
          orderItems.value[selectedOrderIndex.value].subMenuEntity?.id ?? '',
    );
    response.fold((l) {}, (r) {
      remarks.value = r ?? [];
      remarks.refresh();
    });
  }

  Future<List<RemarkEntity>?> getRemarksForModifier(String id) async {
    final response = await remarkRepo.getRemarks(
      subMenuId: id,
    );
    return response.fold((l) {
      return null;
    }, (r) {
      return r ?? [];
    });
  }

  Future<Iterable<SubMenuEntity>?> onSearchSubMenu(String value) async {
    if (value.isEmpty) return [];
    final response = await menuRepo.searchSubMenu(value: value);
    return response.fold((l) {
      return [];
    }, (r) {
      logger.f(r);
      return r ?? [];
    });
  }
}
