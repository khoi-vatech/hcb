import '../../entities/dto/responses/modifier_item_dto.dart';
import '../../entities/dto/responses/sub_menu_from_detail_dto.dart';
import '../../entities/modifier_item_entity.dart';

class ModifierDtoToEntity {
  ModifierDtoToEntity._();

  static ModifierItemEntity mapFromDto(ModifierItemDto dto) {
    return ModifierItemEntity(
      id: dto.id?.trim(),
      name: dto.name,
      modifierCode: dto.modifierCode,
      price: dto.price,
      quantity: dto.quantity,
    );
  }

  static ModifierItemEntity mapFromDetailDtoAndComboEntity({
    required SubMenuFromDetailDto dto,
    required ModifierItemEntity entity,
  }) {
    return ModifierItemEntity(
      id: entity.id?.trim(),
      name: entity.name,
      descName:
          (dto.name?.trim().isEmpty ?? true) ? null : (dto.name ?? '').trim(),
      modifierCode: entity.modifierCode,
      price: entity.price,
      quantity: entity.quantity,
    );
  }
}
