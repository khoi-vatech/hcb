// create a class HomeBinding
import 'package:get/get.dart';
import 'package:hcb/core/apis/api_host.dart';
import 'package:hcb/core/local_storage/local_storage_services.dart';
import 'package:hcb/core/repos/auth_repo.dart';
import 'package:hcb/core/repos/test_connection_repo.dart';
import 'package:hcb/utils/app_state.dart';
import 'package:hcb/views/auth/login_controller.dart';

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
