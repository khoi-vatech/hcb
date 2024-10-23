import 'dart:developer';

import 'package:get/get.dart';
import 'package:hcb/core/apis/api_host.dart';
import 'package:hcb/core/apis/config_api.dart';
import 'package:hcb/core/local_storage/local_storage_services.dart';

class AppApis {
  static Future<void> init() async {
    log('Starting AppApis...', name: 'AppApis');
    LocalStorageServices localStorage = Get.find<LocalStorageServices>();
    final serverIp = (await localStorage.getConfig())?.serverIp ?? '';
    final path = (await localStorage.getConfig())?.path ?? '';
    Get.put<ApiHost>(ApiHost(domain: serverIp, path: path), permanent: true);
    Get.put<ConfigApi>(ConfigApi(), permanent: true);
    log('All app api started! ✅', name: 'AppApis');
  }
}
