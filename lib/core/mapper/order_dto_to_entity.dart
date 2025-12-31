import '../../entities/combo_entity.dart';
import '../../entities/dto/responses/order_dto.dart';
import '../../entities/order_entity.dart';
import '../../entities/sub_menu_entity.dart';
import '../../utils/app_extensions.dart';

class OrderDtoToEntity {
  OrderDtoToEntity._();

  static OrderEntity mapFromDto(OrderDto dto) {
    return OrderEntity(
      quantity: dto.qty,
      status: dto.status != null ? dto.status.toString() : '',
      isLocal: false,
      splited: dto.splited != null ? '${dto.splited}' : null,
      orderTime: dto.timeConfirmed?.toLocal(),
      userOrder: dto.userOrder,
      subMenuEntity: SubMenuEntity(
        id: dto.itemCode?.trim(),
        name: dto.description,
        descName: dto.recptDesc,
        price: dto.orgPrice,
        canDiscount: dto.discountable.fromYN,
        isPromotion: dto.promoCode.fromYN,
        tax: double.tryParse('${dto.tax ?? 0}'),
        promotion: double.tryParse('${dto.promoQty ?? 0}'),
        seqNo: dto.seqNo,
        type: dto.itemType,
        weight: dto.weightItem.fromYN,
        remark: dto.instruction,
      ),
    );
  }

  static List<ComboEntity> combineCombos(List<OrderDto> dtos) {
    return dtos.map((dto) {
      return ComboEntity(
        id: dto.itemCode?.trim(),
        canEditQuantity: false,
        modifierId: ((dto.comboClass?.trim())?.isEmpty ?? true)
            ? null
            : dto.comboClass?.trim(),
        name: dto.description,
        descName: dto.recptDesc,
        quantity: dto.qty,
        hidden: dto.hidden.fromYN,
        remark: dto.instruction,
        price: dto.orgPrice ?? 0,
        seqNo: dto.seqNo,
      );
    }).toList();
  }

  static List<OrderEntity> mapFromDtoList(List<OrderDto> dtos) {
    List<OrderEntity> orders = [];
    int index = 0;
    int comboIndex = -1;
    while (index < dtos.length) {
      final dto = dtos[index];
      if (dto.itemType?.toUpperCase() == 'N' ||
          dto.itemType?.toUpperCase() == 'C' ||
          dto.itemType?.toUpperCase() == 'P' ||
          dto.itemType?.toUpperCase() == 'O') {
        ++index;
        orders.add(mapFromDto(dto));
        comboIndex = -1;
        continue;
      } else if (dto.itemType == 'M') {
        while (index < dtos.length && dtos[index].itemType == 'M') {
          if (comboIndex == -1) comboIndex = index;
          ++index;
        }
        List<ComboEntity> combos =
            combineCombos(dtos.sublist(comboIndex, index));
        orders.last = orders.last.copyWith(
          subMenuEntity: orders.last.subMenuEntity?.copyWith(combos: combos),
          status: orders.last.status,
          splited: orders.last.splited,
          orderTime: orders.last.orderTime,
          userOrder: orders.last.userOrder,
        );
        continue;
      } else {
        break;
      }
    }
    return orders;
  }
}
