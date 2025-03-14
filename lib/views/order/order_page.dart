import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../entities/remark_entity.dart';
import '../../utils/app_assets.dart';
import '../../common_widgets/item_button_widget.dart';
import '../../common_widgets/item_gridview_widget.dart';
import '../../common_widgets/row_data_model_widget.dart';
import '../../language/language.dart';
import '../../utils/app_constants.dart';
import '../../utils/app_extensions.dart';
import '../auth/widgets/custom_popup_menu_button_widget.dart';
import '../auth/widgets/custom_popup_menu_item_widget.dart';
import 'order_controller.dart';
import 'widgets/action_button_widget.dart';
import 'widgets/search_anchor_widget.dart';

class OrderView extends GetView<OrderController> {
  const OrderView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final ordersHeight =
        size.height < 800 ? size.height / 4.5 : size.height / 3.5;
    final gridDelegateMenu = SliverGridDelegateWithMaxCrossAxisExtent(
      maxCrossAxisExtent: size.width < 600 ? 100 : 150,
      childAspectRatio: 1.5,
      crossAxisSpacing: 4,
      mainAxisSpacing: 4,
    );
    final gridDelegateSubMenu = SliverGridDelegateWithMaxCrossAxisExtent(
      maxCrossAxisExtent: size.width < 600 ? 150 : 180,
      childAspectRatio: 1.8,
      crossAxisSpacing: 4,
      mainAxisSpacing: 4,
    );
    final double width = HeaderOrderTable.fullWidth;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          onPressed: controller.onPop,
          icon: const Icon(Icons.arrow_back_ios),
        ),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        title: Obx(
          () {
            final totalOrderItems = controller.maxSeqNo.value - 1;
            final cashierName = controller.appState.currentUser?.name ?? '';
            final tableId =
                controller.selectedTable.value?.fullGroupedName ?? '';
            return Text('$tableId ($totalOrderItems)-$cashierName');
          },
        ),
        titleSpacing: 0,
        actions: [
          Obx(
            () => IconButton(
              onPressed: controller.oldOrderItems.value.isEmpty
                  ? null
                  : controller.showSummaryOrdersDialog,
              icon: Icon(
                Icons.functions_rounded,
                color: Theme.of(context).primaryColor,
              ),
            ),
          ),
          if (size.width > 450) const Gap(8),
          Obx(
            () => controller.orderItems.value.isNotEmpty
                ? TextButton.icon(
                    onPressed: controller.orderItems.value.isEmpty &&
                            controller.oldOrderItems.value.isEmpty
                        ? null
                        : controller.sendOrder,
                    label: Text(
                      controller.oldOrderItems.value.isNotEmpty
                          ? controller.orderItems.value.isEmpty
                              ? LanguageKey.resend.tr
                              : LanguageKey.send.tr
                          : LanguageKey.send.tr,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    icon: const Icon(Icons.send_rounded),
                    iconAlignment: IconAlignment.end,
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                    ),
                  ).paddingOnly(right: 8)
                : const SizedBox.shrink(),
          ),
        ],
      ),
      body: SafeArea(
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) {
            if (didPop) {
              return;
            }
            controller.onPop();
          },
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: FocusScope.of(context).unfocus,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Transform.scale(
                  scale: size.width > width ? size.width / width : 1,
                  alignment: Alignment.topLeft,
                  child: GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () => {
                      FocusScope.of(context).unfocus(),
                      controller.selectOrder(),
                    },
                    child: SizedBox(
                      height: ordersHeight,
                      child: SingleChildScrollView(
                        controller: controller.horizontalScrollController,
                        scrollDirection: Axis.horizontal,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              height: 1,
                              width: width,
                              child: ColoredBox(
                                color: Theme.of(context).disabledColor,
                              ),
                            ),
                            RowDataModelWidget(
                              color: Theme.of(context).splashColor,
                              dataModelWidgets:
                                  controller.headerDataModelWidgets,
                            ),
                            SizedBox(
                              height: 1,
                              width: width,
                              child: ColoredBox(
                                color: Theme.of(context).disabledColor,
                              ),
                            ),
                            Expanded(
                              child: SingleChildScrollView(
                                controller: controller.verticalScrollController,
                                child: Column(
                                  children: [
                                    Obx(() {
                                      return Column(
                                        children: [
                                          ...controller.oldOrderItems.value
                                              .asMap()
                                              .map(
                                                (index, value) => MapEntry(
                                                  index,
                                                  RowDataModelWidget(
                                                    dataModelWidgets: value
                                                        .toRowDataWidget(true),
                                                    isDiveder: false,
                                                    color: index % 2 != 0
                                                        ? Theme.of(context)
                                                            .splashColor
                                                            .withOpacity(.3)
                                                        : null,
                                                  ),
                                                ),
                                              )
                                              .values,
                                          if (controller
                                              .oldOrderItems.value.isNotEmpty)
                                            SizedBox(
                                              height: 1,
                                              width: width,
                                              child: ColoredBox(
                                                color: Theme.of(context)
                                                    .disabledColor,
                                              ),
                                            ),
                                        ],
                                      );
                                    }),
                                    SizedBox(
                                      width: width,
                                      child: Obx(
                                        () => AnimatedList(
                                          shrinkWrap: true,
                                          key: controller.animatedListKey,
                                          physics:
                                              const ClampingScrollPhysics(),
                                          itemBuilder:
                                              (context, index, animation) {
                                            final item = controller
                                                .orderItems.value[index];
                                            final key =
                                                GlobalObjectKey(item.hashCode);
                                            return SlideTransition(
                                              key: key,
                                              position: Tween<Offset>(
                                                begin: const Offset(.3, 0),
                                                end: Offset.zero,
                                              ).animate(animation),
                                              child: RowDataModelWidget(
                                                onTap: () =>
                                                    controller.selectOrder(
                                                  index: index,
                                                ),
                                                onLongPress: () => controller
                                                    .onLongPressedOrder(index),
                                                color: controller
                                                        .highlightedIndexes
                                                        .value
                                                        .contains(index)
                                                    ? Colors.greenAccent
                                                    : controller.selectedOrderIndex
                                                                .value ==
                                                            index
                                                        ? Theme.of(context)
                                                            .colorScheme
                                                            .primaryContainer
                                                        : index % 2 != 0
                                                            ? Theme.of(context)
                                                                .splashColor
                                                                .withOpacity(.3)
                                                            : null,
                                                dataModelWidgets: controller
                                                    .orderItems.value[index]
                                                    .toRowDataWidget(false),
                                                isDiveder: false,
                                              ),
                                            );
                                          },
                                          initialItemCount: controller
                                              .orderItems.value.length,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ).paddingOnly(
                  bottom: size.width > width
                      ? ordersHeight * (size.width / width) - ordersHeight
                      : 0,
                ),
                const Divider(height: 1, thickness: 1),
                Padding(
                  padding: const EdgeInsets.only(left: 4, right: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Obx(
                              () => ActionButtonWidget(
                                disabled:
                                    controller.selectedOrderIndex.value == -1 ||
                                            controller.orderItems.value.isEmpty
                                        ? List.filled(3, true, growable: false)
                                        : controller
                                                    .orderItems
                                                    .value[controller
                                                        .selectedOrderIndex
                                                        .value]
                                                    .subMenuEntity
                                                    ?.type
                                                    ?.toUpperCase() ==
                                                'C'
                                            ? [true, true, false]
                                            : List.filled(3, false,
                                                growable: false),
                                onAdd: () => controller.increaseOrderQuantity(
                                  isHighlightAndScroll: false,
                                ),
                                onDelete: controller.deleteOrder,
                                onRemove: () =>
                                    controller.decreaseOrderQuantity(
                                  isHighlightAndScroll: false,
                                ),
                              ),
                            ),
                            Obx(
                              () => IconButton.filledTonal(
                                style: FilledButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                ),
                                onPressed:
                                    controller.oldOrderItems.value.isNotEmpty
                                        ? controller.moveTable
                                        : null,
                                icon: SvgPicture.asset(
                                  AppAssests.moveTable,
                                  height: 24,
                                  width: 24,
                                  colorFilter: ColorFilter.mode(
                                    controller.oldOrderItems.value.isNotEmpty
                                        ? Theme.of(context).colorScheme.primary
                                        : Theme.of(context).disabledColor,
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ),
                            ),
                            if (size.width > 600)
                              Expanded(
                                child: SearchAnchorWidget(
                                  searchController: controller.searchController,
                                  search: controller.onSearchSubMenu,
                                  onSelectedSearchedSubMenu:
                                      controller.selectSubMenu,
                                ),
                              ),
                          ],
                        ),
                      ),
                      const Gap(4),
                      Obx(
                        () => GestureDetector(
                          onTap: controller.showOrderPriceDialog,
                          child: Container(
                            height: 36,
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Theme.of(context)
                                  .colorScheme
                                  .primaryContainer,
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(
                                color: Theme.of(context).colorScheme.primary,
                                width: 1,
                              ),
                            ),
                            child: Text(
                              controller.acturalTotalPrice.toCurrency,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Obx(
                      () => GestureDetector(
                        onTap: controller.onSelectedPersons,
                        child: Container(
                          width: 36,
                          height: 36,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color:
                                Theme.of(context).colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(
                              color: Theme.of(context).colorScheme.primary,
                              width: 1,
                            ),
                          ),
                          child: Text(
                            '${controller.persons}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Gap(8),
                    Expanded(
                      child: Obx(
                        () => TextField(
                          controller: controller.remarkController,
                          focusNode: controller.focusNode,
                          decoration: InputDecoration(
                            isDense: true,
                            contentPadding:
                                const EdgeInsetsDirectional.symmetric(
                              vertical: 10,
                            ).copyWith(start: 12, end: 10),
                            labelText: LanguageKey.remark.tr,
                            border: const OutlineInputBorder(),
                          ),
                          style: const TextStyle(fontSize: 14),
                          enabled: controller.selectedOrderIndex.value != -1,
                          onChanged: (value) =>
                              controller.onChangedRemark(value),
                        ),
                      ),
                    ),
                    const Gap(8),
                    Expanded(
                      child: Obx(
                        () => CustomPopupMenuButtonWidget<RemarkEntity>(
                          enabled: controller.selectedOrderIndex.value != -1 &&
                              controller.remarks.value.isNotEmpty,
                          position: PopupMenuPosition.under,
                          items: (context) {
                            return controller.remarks.value.map((e) {
                              return CustomPopupMenuItemWidget<RemarkEntity>(
                                value: e,
                                onTap: () => controller.onSelectedRemark(e),
                                child: Text(e.name ?? ''),
                              );
                            }).toList();
                          },
                          child: Container(
                            decoration: BoxDecoration(
                                border: Border.all(
                                  color:
                                      controller.selectedOrderIndex.value != -1
                                          ? Theme.of(context).dividerColor
                                          : Theme.of(context).splashColor,
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(4)),
                            height: 41,
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                LanguageKey.sampleRemark.tr,
                                style: TextStyle(
                                  color:
                                      controller.selectedOrderIndex.value != -1
                                          ? null
                                          : Theme.of(context).disabledColor,
                                ),
                              ).paddingOnly(left: 12),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ).paddingSymmetric(horizontal: 8),
                Expanded(
                  child: LayoutBuilder(builder: (context, constraints) {
                    return Obx(() {
                      final maxHeight = controller.subMenus.value.isEmpty
                          ? constraints.maxHeight - 8
                          : size.height / 4;
                      return Column(
                        children: [
                          ConstrainedBox(
                            constraints: BoxConstraints(
                              maxHeight: maxHeight,
                            ),
                            child: ItemGridviewWidget(
                              gridDelegate: gridDelegateMenu,
                              itemCount: controller.menus.value.length,
                              itemBuilder: (context, index) {
                                final item = controller.menus.value[index];
                                return ItemButtonWidget(
                                  key: GlobalObjectKey(item.hashCode),
                                  bgColor: item.bgColor,
                                  fgColor: item.fgColor,
                                  border: controller.selectedMenu.value == item
                                      ? const BorderSide(
                                          color: Colors.black,
                                          width: 2,
                                          strokeAlign:
                                              BorderSide.strokeAlignOutside,
                                        )
                                      : null,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  text: '${item.name?.trim()}',
                                  onPressed: () async {
                                    await controller.selectMenu(item);
                                  },
                                );
                              },
                            ),
                          ),
                          if (controller.subMenus.value.isNotEmpty) ...[
                            Divider(
                              height: 1,
                              thickness: 1,
                              color: Theme.of(context).dividerColor,
                            ),
                            const Gap(4),
                          ],
                          Expanded(
                            child:
                                LayoutBuilder(builder: (context, constraints) {
                              return ListView(
                                primary: false,
                                children: [
                                  Theme(
                                    data: Theme.of(context).copyWith(
                                      dividerColor: Colors.transparent,
                                      listTileTheme: const ListTileThemeData(
                                        minVerticalPadding: 0,
                                      ),
                                    ),
                                    child: ExpansionTile(
                                      maintainState: true,
                                      dense: true,
                                      controller:
                                          controller.expansionTileController,
                                      showTrailingIcon: false,
                                      expansionAnimationStyle: AnimationStyle(
                                        curve: Curves.easeIn,
                                        duration: Duration(
                                          milliseconds:
                                              controller.subMenus.value.length >
                                                      12
                                                  ? 800
                                                  : 400,
                                        ),
                                      ),
                                      title: const SizedBox.shrink(),
                                      minTileHeight: 0,
                                      children: [
                                        ItemGridviewWidget(
                                          padding: const EdgeInsets.symmetric(
                                                  horizontal: 8)
                                              .copyWith(bottom: 16, top: 0),
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          gridDelegate: gridDelegateSubMenu,
                                          itemCount:
                                              controller.subMenus.value.length,
                                          itemBuilder: (context, index) {
                                            final item = controller
                                                .subMenus.value[index];
                                            return ItemButtonWidget(
                                              bgColor: controller
                                                  .selectedMenu.value?.bgColor,
                                              fgColor: controller
                                                  .selectedMenu.value?.fgColor,
                                              text: '${item.name?.trim()}',
                                              onPressed: item.runOut == 0
                                                  ? () => controller
                                                      .selectSubMenu(item)
                                                  : null,
                                              onLongPressed: item.runOut == 0 &&
                                                      !item.isOpen &&
                                                      !item.isCombo
                                                  ? () => controller
                                                      .onLongPressedSubMenu(
                                                          item)
                                                  : null,
                                              fontSize: 13,
                                              fontWeight: FontWeight.w500,
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              );
                            }),
                          ),
                        ],
                      );
                    });
                  }),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
