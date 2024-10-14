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
}
