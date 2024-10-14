import '../../entities/dto/responses/modifier_item_dto.dart';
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
}
