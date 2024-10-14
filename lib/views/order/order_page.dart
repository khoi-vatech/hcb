import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:hcb/utils/app_constants.dart';
import 'package:hcb/utils/app_extensions.dart';
import '../../common_widgets/item_button_widget.dart';
import '../../common_widgets/item_gridview_widget.dart';
import '../../common_widgets/row_data_model_widget.dart';

import 'order_controller.dart';
import 'widgets/action_button_widget.dart';

class OrderView extends GetView<OrderController> {
  const OrderView({super.key});

  @override
  Widget build(BuildContext context) {
    const gridDelegate = SliverGridDelegateWithMaxCrossAxisExtent(
      maxCrossAxisExtent: 100,
      childAspectRatio: 1.5,
      crossAxisSpacing: 8,
      mainAxisSpacing: 8,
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
          () => Text(controller.selectedTable.value?.fullGroupedName ?? ''),
        ),
      ),
      body: SafeArea(
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (_, __) => controller.onPop(),
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: controller.focusNode.unfocus,
            child: Column(
              children: [
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: controller.selectOrder,
                  child: SizedBox(
                    height: 300,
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
                            dataModelWidgets: controller.headerDataModelWidgets,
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
                                        ...controller.oldOrderItems.value.map(
                                          (e) => RowDataModelWidget(
                                            dataModelWidgets: e.toRowDataWidget,
                                            isDiveder: false,
                                          ),
                                        ),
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
                                        physics: const ClampingScrollPhysics(),
                                        itemBuilder:
                                            (context, index, animation) {
                                          return SlideTransition(
                                            position: Tween<Offset>(
                                              begin: const Offset(.3, 0),
                                              end: Offset.zero,
                                            ).animate(animation),
                                            child: RowDataModelWidget(
                                              onTap: () =>
                                                  controller.selectOrder(
                                                index: index,
                                              ),
                                              color: controller
                                                      .highlightedIndexes.value
                                                      .contains(index)
                                                  ? Colors.greenAccent
                                                  : controller.selectedOrderIndex
                                                              .value ==
                                                          index
                                                      ? Theme.of(context)
                                                          .colorScheme
                                                          .primaryContainer
                                                      : null,
                                              dataModelWidgets: controller
                                                  .orderItems
                                                  .value[index]
                                                  .toRowDataWidget,
                                              isDiveder: false,
                                            ),
                                          );
                                        },
                                        initialItemCount:
                                            controller.orderItems.value.length,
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
                const Divider(height: 1, thickness: 1),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Row(
                    children: [
                      const Text('Persons: '),
                      Obx(
                        () => GestureDetector(
                          onTap: controller.onSelectPersons,
                          child: Container(
                            width: 36,
                            height: 36,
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
                      const Spacer(),
                      const Text('Total: '),
                      Obx(
                        () => Container(
                          height: 36,
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          alignment: Alignment.centerLeft,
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
                            '${controller.acturalTotalPrice}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Obx(
                  () => ActionButtonWidget(
                    disabled: controller.selectedOrderIndex.value == -1,
                    onAdd: () => controller.increaseOrderQuantity(
                      isHighlightAndScroll: false,
                    ),
                    onDelete: controller.deleteOrder,
                    onRemove: () => controller.decreaseOrderQuantity(
                      isHighlightAndScroll: false,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Obx(
                          () => TextField(
                            controller: controller.remarkController,
                            focusNode: controller.focusNode,
                            decoration: const InputDecoration(
                              labelText: 'Remark',
                              border: OutlineInputBorder(),
                            ),
                            enabled: controller.selectedOrderIndex.value != -1,
                            onChanged: (value) =>
                                controller.onChangedRemark(value),
                          ),
                        ),
                      ),
                      const Gap(16),
                      Obx(
                        () => ElevatedButton(
                          onPressed: controller.orderItems.value.isEmpty &&
                                  controller.oldOrderItems.value.isEmpty
                              ? null
                              : controller.sendOrder,
                          child: Text(
                            controller.oldOrderItems.value.isNotEmpty
                                ? controller.orderItems.value.isEmpty
                                    ? 'Re-send'
                                    : 'Send'
                                : 'Send',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Obx(
                    () => Column(
                      children: [
                        ItemGridviewWidget(
                          gridDelegate: gridDelegate,
                          itemCount: controller.menus.value.length,
                          itemBuilder: (context, index) {
                            final item = controller.menus.value[index];
                            return ItemButtonWidget(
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
                              onPressed: () => controller.selectMenu(item),
                            );
                          },
                        ),
                        if (controller.subMenus.value.isNotEmpty) ...[
                          Divider(
                            height: 1,
                            thickness: 1,
                            color: Theme.of(context).dividerColor,
                          ),
                          const Gap(8),
                        ],
                        Expanded(
                          child: ListView(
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
                                  dense: true,
                                  controller:
                                      controller.expansionTileController,
                                  showTrailingIcon: false,
                                  expansionAnimationStyle: AnimationStyle(
                                    curve: Curves.easeIn,
                                    duration: Duration(
                                      milliseconds:
                                          controller.subMenus.value.length > 12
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
                                      gridDelegate: gridDelegate,
                                      itemCount:
                                          controller.subMenus.value.length,
                                      itemBuilder: (context, index) {
                                        final item =
                                            controller.subMenus.value[index];
                                        return ItemButtonWidget(
                                          bgColor: controller
                                              .selectedMenu.value?.bgColor,
                                          fgColor: controller
                                              .selectedMenu.value?.fgColor,
                                          text: '${item.name?.trim()}',
                                          onPressed: () =>
                                              controller.selectSubMenu(item),
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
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
    );
  }
}
