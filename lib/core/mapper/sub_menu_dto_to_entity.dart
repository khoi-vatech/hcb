import '../../entities/dto/responses/sub_menu_from_detail_dto.dart';
import '../../entities/dto/responses/sub_menu_from_list_dto.dart';
import '../../entities/sub_menu_entity.dart';
import '../../utils/app_extensions.dart';

class SubMenuDtoToEntity {
  SubMenuDtoToEntity._();

  static SubMenuEntity mapFromListDto(SubMenuFromListDto dto) {
    return SubMenuEntity(
      id: dto.id?.trim(),
      name: dto.name,
      runOut: dto.runOut ?? 0,
    );
  }

  static SubMenuEntity mapFromDetailDtoAndEntity({
    required SubMenuFromDetailDto dto,
    required SubMenuEntity entity,
  }) {
    return SubMenuEntity(
      id: entity.id?.trim(),
      name: entity.name,
      descName:
          (dto.name?.trim().isEmpty ?? true) ? null : (dto.name ?? '').trim(),
      seqNo: entity.seqNo,
      price: dto.price,
      type: dto.isComboPack,
      weight: dto.weight?.fromYN,
      isPromotion: dto.isPromote?.fromYN,
      promotion: dto.promote,
      canDiscount: dto.canDiscount?.fromYN,
      tax: dto.tax,
      runOut: entity.runOut,
      remark: entity.remark,
    );
  }

  static SubMenuEntity mapFromSearchDtoAndEntity({
    required SubMenuFromDetailDto dto,
  }) {
    return SubMenuEntity(
      id: dto.id?.trim(),
      name: dto.name,
      descName:
          (dto.name?.trim().isEmpty ?? true) ? null : (dto.name ?? '').trim(),
      price: dto.price,
      type: dto.isComboPack,
      weight: dto.weight?.fromYN,
      isPromotion: dto.isPromote?.fromYN,
      promotion: dto.promote,
      canDiscount: dto.canDiscount?.fromYN,
      tax: dto.tax,
      runOut: dto.runOut,
    );
  }
}
