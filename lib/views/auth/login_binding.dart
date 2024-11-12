// create a class HomeBinding
import 'package:get/get.dart';
import '../../core/apis/api_host.dart';
import '../../core/local_storage/local_storage_services.dart';
import '../../core/repos/auth_repo.dart';
import '../../core/repos/test_connection_repo.dart';
import '../../utils/app_state.dart';
import 'login_controller.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(
      () => LoginController(
        testConnectionRepo: Get.find<TestConnectionRepo>(),
        authRepo: Get.find<AuthRepo>(),
        api: Get.find<ApiHost>(),
        localStorage: Get.find<LocalStorageServices>(),
        appState: Get.find<AppState>(),
      ),
    );
  }
}
