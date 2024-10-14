import 'package:dartz/dartz.dart';
import '../../entities/combo_entity.dart';
import '../../entities/data_error.dart';
import '../../entities/menu_entity.dart';
import '../../entities/modifier_item_entity.dart';
import '../../entities/sub_menu_entity.dart';

abstract class MenuRepo {
  Future<Either<DataError, List<MenuEntity>?>> getMenus();
  Future<Either<DataError, List<SubMenuEntity>?>> getSubMenus({
    required String menuId,
  });
  Future<Either<DataError, SubMenuEntity?>> getSubMenu({
    required SubMenuEntity subMenu,
  });
  Future<Either<DataError, List<ComboEntity>?>> getCombo({
    required SubMenuEntity subMenu,
  });
  Future<Either<DataError, List<ModifierItemEntity>?>> getModifiers({
    required ComboEntity combo,
  });
}
