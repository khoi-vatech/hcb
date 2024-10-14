import 'dart:developer';

import 'package:get/get.dart';
import 'package:hcb/core/local_storage/local_storage_services.dart';
import 'package:hcb/utils/app_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppServices {
  static Future<void> init() async {
    log('Starting AppServices...', name: 'AppServices');
    await Get.putAsync<SharedPreferences>(() async {
      return await SharedPreferences.getInstance();
    });
    Get.lazyPut<LocalStorageServices>(
      () => LocalStorageServicesImpl(
        sharedPreferences: Get.find<SharedPreferences>(),
      ),
    );
    Get.put(AppState());
    log('All app services started! ✅', name: 'AppServices');
  }
}
