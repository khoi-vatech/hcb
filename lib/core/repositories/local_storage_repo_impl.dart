import 'package:hcb/core/local_storage/local_storage_services.dart';
import 'package:hcb/entities/config_entity.dart';

import '../repos/local_storage_repo.dart';

class LocalStorageRepoImpl implements LocalStorageRepo {
  final LocalStorageServices localStorage;
  ConfigEntity? config;

  LocalStorageRepoImpl({required this.localStorage});

  @override
  Future<bool> clearConfig() async {
    return await localStorage.clearConfig();
  }

  @override
  Future<ConfigEntity?> getConfig() async {
    config = await localStorage.getConfig();
    return config;
  }

  @override
  Future<bool> saveConfig(ConfigEntity config) async {
    return await localStorage.saveConfig(config);
  }
}
