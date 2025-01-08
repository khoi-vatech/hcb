import '../entities/sub_menu_entity.dart';
import '../entities/user_entity.dart';

class AppState {
  UserEntity? currentUser;
  Map<String, SubMenuEntity> subMenus = {};
}
