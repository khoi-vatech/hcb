import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../language/language.dart';
import '../../common_widgets/item_button_widget.dart';
import '../../common_widgets/item_gridview_widget.dart';
import 'home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: controller.logout,
          icon: const Icon(Icons.arrow_back_ios),
        ),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        title: Obx(() => Text(controller.userName.value)),
        actions: [
          IconButton(
            onPressed: controller.onRefresh,
            icon: Transform.flip(
              flipX: true,
              child: Transform.rotate(
                angle: -math.pi * 1.3,
                alignment: Alignment.center,
                child: Icon(
                  Icons.replay_circle_filled_rounded,
                  color: Theme.of(context).primaryColor,
                  size: 32,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: PopScope(
          canPop: false,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Obx(
                      () => DropdownMenu(
                        dropdownMenuEntries: controller.sections.value
                            .map((s) =>
                                DropdownMenuEntry(value: s, label: '${s.name}'))
                            .toList(),
                        label: Text(LanguageKey.section.tr),
                        expandedInsets: EdgeInsets.zero,
                        initialSelection: controller.selectedSection.value,
                        onSelected: (value) => controller.selectSession(value),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async {
                      await Future.delayed(const Duration(milliseconds: 200))
                          .then((_) {
                        controller.onRefresh();
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Obx(
                        () => ItemGridviewWidget(
                          gridDelegate:
                              SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: size.width < 600 ? 120 : 200,
                            childAspectRatio: 1.8,
                            crossAxisSpacing: 8,
                            mainAxisSpacing: 8,
                          ),
                          itemCount: controller.tables.value.length,
                          itemBuilder: (context, index) {
                            final item = controller.tables.value[index];
                            return ItemButtonWidget(
                              bgColor: controller.getColorByStatus(
                                item.status ?? 'A',
                              ),
                              fgColor: Colors.black,
                              text: item.fullGroupedName,
                              fontSize: 16,
                              onPressed: () => controller.selectTable(index),
                            );
                          },
                        ),
                      ),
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
