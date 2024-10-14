import 'package:hcb/entities/config_entity.dart';

abstract class LocalStorageRepo {
  Future<void> saveConfig(ConfigEntity config);

  Future<ConfigEntity?> getConfig();

  Future<void> clearConfig();
  
}