// create a class HomeBinding
import 'package:get/get.dart';
import 'package:hcb/core/repos/section_repo.dart';
import 'package:hcb/utils/app_state.dart';
import 'package:hcb/views/home/home_controller.dart';

import '../../core/repos/order_repo.dart';
import '../../core/repos/table_repo.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(
      () => HomeController(
        sectionRepo: Get.find<SectionRepo>(),
        tableRepo: Get.find<TableRepo>(),
        orderRepo: Get.find<OrderRepo>(),
        appState: Get.find<AppState>(),
      ),
    );
  }
}
