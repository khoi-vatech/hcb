// create a class HomeBinding
import 'package:get/get.dart';
import '../../core/repos/order_repo.dart';
import '../../core/repos/section_repo.dart';
import '../../core/repos/table_repo.dart';
import '../../utils/app_state.dart';
import 'home_controller.dart';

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
