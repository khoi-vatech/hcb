import 'package:hcb/entities/sub_menu_entity.dart';
import 'package:hcb/entities/user_entity.dart';

class AppState {
  UserEntity? currentUser;
  Map<String, SubMenuEntity> subMenus = {};
}
