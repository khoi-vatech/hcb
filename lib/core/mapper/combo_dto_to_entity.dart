import '../../entities/dto/responses/sub_menu_from_detail_dto.dart';
import '../../utils/app_extensions.dart';
import '../../entities/combo_entity.dart';
import '../../entities/dto/responses/combo_dto.dart';

class ComboDtoToEntity {
  ComboDtoToEntity._();

  static ComboEntity mapFromDto(ComboDto dto) {
    return ComboEntity(
      id: dto.id?.trim(),
      name: dto.name,
      quantity: dto.quantity?.toInt(),
      modifierId: (dto.modifierId?.trim().isNotEmpty ?? false)
          ? dto.modifierId?.trim()
          : null,
      hidden: dto.hidden?.fromYN,
      canEditQuantity: dto.canEditQuantity?.fromYN,
    );
  }

  static ComboEntity mapFromDetailDtoAndComboEntity({
    required SubMenuFromDetailDto dto,
    required ComboEntity entity,
  }) {
    return ComboEntity(
      id: entity.id?.trim(),
      name: entity.name,
      descName:
          (dto.name?.trim().isEmpty ?? true) ? null : (dto.name ?? '').trim(),
      quantity: entity.quantity?.toInt(),
      modifierId: entity.modifierId?.trim(),
      hidden: entity.hidden,
      canEditQuantity: entity.canEditQuantity,
    );
  }
}
