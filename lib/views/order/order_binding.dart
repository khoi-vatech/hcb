// create a class HomeBinding
import 'package:get/get.dart';

import '../../core/repos/local_storage_repo.dart';
import '../../core/repos/menu_repo.dart';
import '../../core/repos/order_repo.dart';
import '../../utils/app_state.dart';
import 'order_controller.dart';

class OrderBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OrderController>(
      () => OrderController(
        menuRepo: Get.find<MenuRepo>(),
        orderRepo: Get.find<OrderRepo>(),
        localStorageRepo: Get.find<LocalStorageRepo>(),
        appState: Get.find<AppState>(),
      ),
    );
  }
}
