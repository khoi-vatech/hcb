import 'package:hcb/entities/dto/responses/sub_menu_from_list_dto.dart';
import 'package:hcb/entities/sub_menu_entity.dart';
import 'package:hcb/utils/app_extensions.dart';

import '../../entities/dto/responses/sub_menu_from_detail_dto.dart';

class SubMenuDtoToEntity {
  SubMenuDtoToEntity._();

  static SubMenuEntity mapFromListDto(SubMenuFromListDto dto) {
    return SubMenuEntity(
      id: dto.id?.trim(),
      name: dto.name,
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
    );
  }
}
