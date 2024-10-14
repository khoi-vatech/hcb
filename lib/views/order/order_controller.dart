import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import '../../common_widgets/data_model_widget.dart';
import '../../common_widgets/number_picker_dialog.dart';
import '../../core/log.dart';
import '../../core/repos/local_storage_repo.dart';
import '../../core/repos/menu_repo.dart';
import '../../core/repos/order_repo.dart';
import '../../entities/arguments/order_argument_entity.dart';
import '../../entities/combo_entity.dart';
import '../../entities/dto/requests/order_send_request_dto.dart';
import '../../entities/menu_entity.dart';
import '../../entities/modifier_item_entity.dart';
import '../../entities/order_entity.dart';
import '../../entities/sub_menu_entity.dart';
import '../../entities/table_entity.dart';
import '../../utils/app_constants.dart';
import '../../utils/app_enum.dart';
import '../../utils/app_extensions.dart';
import '../../utils/app_state.dart';
import 'dialogs/edit_modifiers_dialog.dart';

class OrderController extends GetxController {
  ExpansionTileController expansionTileController = ExpansionTileController();
  GlobalKey<AnimatedListState>? animatedListKey;

  final MenuRepo menuRepo;
  final OrderRepo orderRepo;
  final LocalStorageRepo localStorageRepo;
  final AppState appState;

  Rxn<TableEntity> selectedTable = Rxn();
  Rx<List<MenuEntity>> menus = Rx<List<MenuEntity>>([]);
  Rx<List<SubMenuEntity>> subMenus = Rx<List<SubMenuEntity>>([]);
  Rxn<MenuEntity> selectedMenu = Rxn();
  Rx<List<OrderEntity>> oldOrderItems = Rx<List<OrderEntity>>([]);
  Rx<List<OrderEntity>> orderItems = Rx<List<OrderEntity>>([]);
  Rx<int> selectedOrderIndex = (-1).obs;
  Rx<List<int>> highlightedIndexes = Rx<List<int>>([]);
  RxInt persons = (0).obs;
  RxInt maxSeqNo = (1).obs;
  List<DataModelWidget> headerDataModelWidgets = [
    ...HeaderOrderTable.dataModels.map(
      (dataModel) => DataModelWidget(dataModel: dataModel),
    ),
  ];

  ScrollController? verticalScrollController;
  ScrollController? horizontalScrollController;
  TextEditingController remarkController = TextEditingController();
  FocusNode focusNode = FocusNode();

  bool get canBack {
    if (oldOrderItems.value.isNotEmpty) {
      if (selectedTable.value?.seatQuantity != persons.value ||
          orderItems.value.isNotEmpty) return false;
      return true;
    }
    if (orderItems.value.isEmpty) return true;
    return false;
  }

  OrderController({
    required this.menuRepo,
    required this.orderRepo,
    required this.localStorageRepo,
    required this.appState,
  });

  Future<void> onPop() async {
    if (canBack) {
      Get.back(result: false);
      return;
    }
    final res = await Get.dialog(
      barrierDismissible: false,
      PopScope(
        canPop: false,
        child: AlertDialog(
          iconPadding: const EdgeInsets.all(16),
          insetPadding: const EdgeInsets.symmetric(horizontal: 8),
          actionsPadding:
              const EdgeInsets.all(8).copyWith(right: 16, bottom: 16),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
          icon: const Icon(
            Icons.warning,
            color: Colors.amber,
            size: 40,
          ),
          content: const Text(
            textAlign: TextAlign.center,
            'New orders have not been sent?\nAre you sure to go back without sending?',
            style: TextStyle(fontSize: 16),
          ),
          actions: [
            FilledButton(
              onPressed: () {
                Get.back(result: true);
              },
              child: const Text('Yes'),
            ),
            FilledButton(
              onPressed: () => Get.back(result: false),
              child: const Text('No'),
            ),
          ],
        ),
      ),
    );
    if (res == true) Get.back(result: false);
  }

  @override
  Future<void> onInit() async {
    super.onInit();
    animatedListKey = GlobalKey<AnimatedListState>();
    verticalScrollController = ScrollController();
    horizontalScrollController = ScrollController();
    if (Get.arguments is! OrderArgumentEntity) return;
    selectedTable.value = (Get.arguments as OrderArgumentEntity).selectedTable;
    persons.value = selectedTable.value?.seatQuantity ?? 0;
    if (selectedTable.value?.orderId?.isEmpty ?? true) {
      getNewOrderId();
    }
    if (persons.value == 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) => onSelectPersons());
    }
    fetchData();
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
    double offset = calculateOffsetOfIndex(index: index);
    await verticalScrollController?.animateTo(
      offset,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutBack,
    );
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
        offset += (16 + orderItems.value[0].heightWidget);
      }
    } else {
      offset += 16 +
          List.generate(
            index,
            (i) => orderItems.value[i].heightWidget,
          ).reduce(
            (value, element) => value + element + 16,
          );
    }
    return offset;
  }

  double get calculateOldOrderHeight {
    double offset = 0;
    if (oldOrderItems.value.isEmpty) return offset;

    if (oldOrderItems.value.length == 1) {
      offset += (17 + orderItems.value[0].heightWidget);
    } else {
      offset += 17 +
          List.generate(
            oldOrderItems.value.length,
            (i) => oldOrderItems.value[i].heightWidget,
          ).reduce(
            (value, element) => value + element + 16,
          );
    }
    return offset;
  }

  void selectMenu(MenuEntity? value) {
    focusNode.unfocus();
    if (selectedMenu.value != value) {
      selectedMenu.value = value;
      expansionTileController.expand();
      getSubMenus();
    } else {
      selectedMenu.value = null;
      expansionTileController.collapse();
      subMenus.value = [];
    }
    menus.refresh();
  }

  Future<void> increaseOrderQuantity(
      {bool isHighlightAndScroll = true, int? i}) async {
    if (selectedOrderIndex.value == -1 && i == null) return;
    final index = i ?? selectedOrderIndex.value;
    if (isHighlightAndScroll) await scrollToIndex(index: index);
    if (isHighlightAndScroll) highlightIndex(index);
    orderItems.value[index] = orderItems.value[index].copyWith(
      quantity: orderItems.value[index].quantity == null
          ? 1
          : orderItems.value[index].quantity! + 1,
    );
    orderItems.refresh();
  }

  Future<void> decreaseOrderQuantity({bool isHighlightAndScroll = true}) async {
    if (selectedOrderIndex.value == -1) return;
    final index = selectedOrderIndex.value;
    if (orderItems.value[index].quantity == 1) {
      orderItems.value.removeAt(index);
      selectedOrderIndex.value = -1;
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
    selectedOrderIndex.value = -1;
    orderItems.refresh();
    animatedListKey?.currentState
        ?.removeItem(index, (context, animation) => const SizedBox());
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
      return;
    }
    selectedOrderIndex.value = index ?? -1;
    if (selectedOrderIndex.value == -1) {
      remarkController.text = '';
      orderItems.refresh();
      return;
    }
    remarkController.text =
        orderItems.value[selectedOrderIndex.value].subMenuEntity?.remark ?? '';
    orderItems.refresh();
  }

  Future<void> onSelectPersons() async {
    final res = await Get.bottomSheet(
      PopScope(
        canPop: false,
        child: NumberPickerDialog(
          maxNumber: 10,
          minNumber: 1,
          initialNumber: persons.value,
        ),
      ),
      isDismissible: false,
      enableDrag: false,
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

  int get acturalTotalPrice {
    double totalPrice = 0;
    for (OrderEntity order in oldOrderItems.value) {
      totalPrice += order.acturalTotal;
    }
    for (OrderEntity order in orderItems.value) {
      totalPrice += order.acturalTotal;
    }
    return totalPrice.ceil();
  }

  void addOrder({
    required SubMenuEntity newItem,
    required List<int> indexes,
  }) {
    if (indexes.isNotEmpty) {
      for (int index in indexes) {
        final subItemInOrder = orderItems.value[index].subMenuEntity;
        if (!(subItemInOrder?.isCombo ?? false)) {
          increaseOrderQuantity(i: index);
          return;
        }

        if (const ListEquality()
            .equals(subItemInOrder?.combos, newItem.combos)) {
          increaseOrderQuantity(i: index);
          return;
        }
      }
    }
    final res = remapOrderSeqNo(
      OrderEntity(subMenuEntity: newItem, quantity: 1),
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
  }) async {
    if (combos.isNotEmpty) {
      newItem = newItem.copyWith(combos: combos);
      final result = await Get.dialog(
        barrierDismissible: false,
        EditModifiersDialog(
          orderName: newItem.name ?? '',
          combos: newItem.combos!,
          onEditModifiers: (List<ComboEntity> newCombos) {
            newItem = newItem.copyWith(combos: newCombos);
          },
        ),
      );
      if (result == false || result == null) return null;
    }
    return newItem;
  }

  String toStringData() {
    List<Map<String, String>> orderItemsList = [];
    orderItems.value.map((order) => order.toListStringOrder()).forEach((e) {
      orderItemsList.addAll(e);
    });
    logger.d(orderItemsList.map((e) => e.values.join('|')).join('\r\n'));
    return orderItemsList.map((e) => e.values.join('|')).join('\r\n');
  }

  void remapSeqNo() {
    for (var order in oldOrderItems.value) {
      final res = (remapOrderSeqNo(order, maxSeqNo.value));
      final result = (order: res.$1, seqNo: res.$2);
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
      // If combo has modifiers
      if (combo.modifiers?.isNotEmpty ?? false) {
        List<ModifierItemEntity>? modifiers = [];
        combo.modifiers?.forEach((modifier) {
          if (modifier.quantity != 0 && modifier.quantity != null) {
            if (newCombo.seqNo != null) {
              newCombo = newCombo.copyWith(seqNo: null);
              seqNo--;
            }
            final newModifier = modifier.copyWith(seqNo: seqNo);
            seqNo++;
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
    remapSeqNo();
    await getMenus();
  }

  Future<void> getMenus() async {
    EasyLoading.show();
    final response = await menuRepo.getMenus();
    EasyLoading.dismiss();
    response.fold(
      (l) => Get.snackbar('Error', 'Cannot get Menus'),
      (r) {
        menus.value = r ?? [];
        if (menus.value.isEmpty) return;
      },
    );
  }

  Future<void> getSubMenus() async {
    final response = await menuRepo.getSubMenus(
      menuId: selectedMenu.value?.id ?? '',
    );
    response.fold(
      (l) => Get.snackbar('Error', 'Cannot get Sub Menus'),
      (r) {
        subMenus.value = r ?? [];
        subMenus.refresh();
      },
    );
  }

  Future<void> selectSubMenu(SubMenuEntity subMenuItem) async {
    SubMenuEntity newItem =
        (await getSubMenuDetail(subMenuItem)) ?? subMenuItem;
    List<ComboEntity>? combos = await getCombos(newItem);
    final item = (combos?.isEmpty ?? true)
        ? null
        : await editModifiers(combos: combos!, newItem: newItem);
    if (item == null && (combos?.isNotEmpty ?? false)) return;
    if (item != null) {
      newItem = item;
    }
    addOrder(newItem: newItem, indexes: findOrderIndex(newItem));
  }

  Future<SubMenuEntity?> getSubMenuDetail(SubMenuEntity item) async {
    if (appState.subMenus[item.id] != null) return appState.subMenus[item.id];
    EasyLoading.show();
    final response = await menuRepo.getSubMenu(subMenu: item);
    EasyLoading.dismiss();
    return response.fold(
      (l) {
        Get.snackbar('Error', 'Cannot get Sub Menu');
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
    EasyLoading.dismiss();
    return response.fold(
      (l) {
        Get.snackbar('Error', 'Cannot get Combo');
        return null;
      },
      (r) async {
        final newList = r
            ?.map(
              (e) async => e.copyWith(
                modifiers: (e.modifierId?.isNotEmpty ?? false)
                    ? (await getModifiers(e))
                    : null,
              ),
            )
            .toList();
        return await Future.wait(newList ?? []);
      },
    );
  }

  Future<List<ModifierItemEntity>?> getModifiers(ComboEntity item) async {
    if (item.id?.isEmpty ?? true) return null;
    EasyLoading.show();
    final response = await menuRepo.getModifiers(combo: item);
    EasyLoading.dismiss();
    return response.fold(
      (l) {
        Get.snackbar('Error', 'Cannot get Modifier');
        return null;
      },
      (r) {
        return r;
      },
    );
  }

  Future<void> getOrder() async {
    if (selectedTable.value == null ||
        (selectedTable.value?.orderId?.isEmpty ?? true)) return;
    EasyLoading.show();
    final response = await orderRepo.getOrders(
      table: selectedTable.value!,
    );
    EasyLoading.dismiss();
    response.fold((l) {
      Get.snackbar('Error', 'Cannot get Orders');
    }, (r) {
      EasyLoading.dismiss();
      oldOrderItems.value = r ?? [];
      oldOrderItems.refresh();
    });
  }

  String get orderLoadTypeString => (oldOrderItems.value.isEmpty)
      ? OrderLoadType.newOrder.getName
      : OrderLoadType.editOrder.getName;

  Future<bool> comfirmResendOrder() async {
    return await Get.dialog(
      PopScope(
        canPop: false,
        child: AlertDialog(
          title: const Text('Resend Order'),
          content: const Text(
            'Do you want to resend the order?',
            style: TextStyle(fontSize: 16),
          ),
          actions: [
            FilledButton(
              onPressed: () => Get.back(result: true),
              child: const Text('Yes'),
            ),
            FilledButton(
              onPressed: () => Get.back(result: false),
              child: const Text('No'),
            ),
          ],
        ),
      ),
      barrierDismissible: false,
    );
  }

  Future<void> sendOrder() async {
    if (selectedTable.value == null ||
        (selectedTable.value?.orderId?.isEmpty ?? true)) return;
    final isResend = oldOrderItems.value.isNotEmpty && orderItems.value.isEmpty;
    final res = await comfirmResendOrder();
    if (res == false) return;
    EasyLoading.show();
    final response = await orderRepo.sendOrder(
      orderSendRequestDto: OrderSendRequestDto(
        dataTableString: toStringData(),
        sendNewOrder: isResend ? '0' : '1',
        reSendOrder: isResend ? '1' : '0',
        typeLoad: orderLoadTypeString,
        posNo: (await localStorageRepo.getConfig())?.posId ?? '',
        orderNo: selectedTable.value?.orderId ?? '0',
        extNo: selectedTable.value?.extension ?? '0',
        splited: '0',
        currTable: selectedTable.value?.id ?? '',
        posBizDate: DateTime.now().toPosString,
        currTableGroup: selectedTable.value?.description,
        noOfPerson: persons.value.toString(),
        salesCode: selectedTable.value?.salesCode ?? '',
        cashierId: appState.currentUser?.id ?? '',
      ),
    );
    EasyLoading.dismiss();
    response.fold((l) {
      Get.snackbar('Error', 'Cannot send Orders');
    }, (r) {
      Get.back(result: true);
    });
  }

  Future<void> getNewOrderId() async {
    EasyLoading.show();
    final response = await orderRepo.getNewOrderId(
      posId: (await localStorageRepo.getConfig())?.posId,
    );
    EasyLoading.dismiss();
    response.fold((l) {
      Get.snackbar('Error', 'Cannot get Order Id');
    }, (r) {
      selectedTable.value = selectedTable.value?.copyWith(orderId: r);
    });
  }
}
