import 'package:hcb/core/apis/api_host.dart';
import 'package:hcb/core/apis/config_api.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../entities/config_entity.dart';

abstract class LocalStorageServices {
  Future<bool> saveConfig(ConfigEntity config);
  Future<ConfigEntity?> getConfig();
  Future<bool> clearConfig();
}

class LocalStorageServicesImpl implements LocalStorageServices {
  final SharedPreferences sharedPreferences;
  LocalStorageServicesImpl({
    required this.sharedPreferences,
  });
  @override
  Future<bool> saveConfig(ConfigEntity config) async {
    return await sharedPreferences.setString('config', config.toJson());
  }

  @override
  Future<ConfigEntity?> getConfig() async {
    final config = sharedPreferences.getString('config');
    final configApi = ConfigApi();
    if (config == null) {
      return ConfigEntity(
        serverIp: ApiHost().domain,
        path:  ApiHost().path,
        storeNo: configApi.storeNo,
        posGroup: configApi.posGroup,
        posId: configApi.posId,
        type: configApi.type,
        vat: configApi.vat,
      );
    }
    return ConfigEntity.fromJson(config);
  }

  @override
  Future<bool> clearConfig() async {
    return await sharedPreferences.remove('config');
  }
}
