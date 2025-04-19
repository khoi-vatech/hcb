import 'dart:developer';
import 'package:get/get.dart';
import '../apis/api_host.dart';
import '../local_storage/local_storage_services.dart';
import '../repos/auth_repo.dart';
import '../repos/local_storage_repo.dart';
import '../repos/menu_repo.dart';
import '../repos/order_repo.dart';
import '../repos/remark_repo.dart';
import '../repos/section_repo.dart';
import '../repos/table_repo.dart';
import '../repos/test_connection_repo.dart';
import '../repositories/auth_repo_impl.dart';
import '../repositories/local_storage_repo_impl.dart';
import '../repositories/menu_repo_impl.dart';
import '../repositories/order_repo_impl.dart';
import '../repositories/remark_repo_impl.dart';
import '../repositories/section_repo_impl.dart';
import '../repositories/table_repo_impl.dart';
import '../repositories/test_connection_repo_impl.dart';

class AppRepos {
  static Future<void> init() async {
    log('Starting AppRepos...', name: 'AppRepos');
        Get.lazyPut<LocalStorageRepo>(
      () => LocalStorageRepoImpl(
        localStorage: Get.find<LocalStorageServices>(),
      ),
      fenix: true,
    );
    Get.lazyPut<TestConnectionRepo>(
      () => TestConnectionRepoImpl(
        api: Get.find<ApiHost>(),
        localStorageRepo: Get.find<LocalStorageRepo>(),
      ),
      fenix: true,
    );
    Get.lazyPut<AuthRepo>(
      () => AuthRepoImpl(
        api: Get.find<ApiHost>(),
      ),
      fenix: true,
    );
    Get.find<LocalStorageServices>().getConfig();
    Get.lazyPut<SectionRepo>(
      () => SectionRepoImpl(
        api: Get.find<ApiHost>(),
      ),
      fenix: true,
    );
    Get.lazyPut<TableRepo>(
      () => TableRepoImpl(
        api: Get.find<ApiHost>(),
      ),
      fenix: true,
    );
    Get.lazyPut<MenuRepo>(
      () => MenuRepoImpl(
        api: Get.find<ApiHost>(),
        localStorageRepo: Get.find<LocalStorageRepo>(),
      ),
      fenix: true,
    );
    Get.lazyPut<OrderRepo>(
      () => OrderRepoImpl(
        api: Get.find<ApiHost>(),
      ),
      fenix: true,
    );
    Get.lazyPut<RemarkRepo>(
      () => RemarkRepoImpl(
        api: Get.find<ApiHost>(),
      ),
      fenix: true,
    );

    log('All app repos started! ✅', name: 'AppRepos');
  }
}
