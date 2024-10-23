import 'package:hcb/entities/dto/responses/order_id_dto.dart';

import '../../entities/table_entity.dart';
import '../../entities/dto/responses/table_dto.dart';

class TableDtoToEntity {
  TableDtoToEntity._();

  static TableEntity mapFromDto(TableDto dto) {
    return TableEntity(
      id: dto.id?.trim(),
      description: dto.description,
      openBy: (dto.openBy?.trim() ?? '').isEmpty ? null : dto.openBy?.trim(),
      status: dto.status,
      salesCode: dto.salesCode,
    );
  }

  static TableEntity mapFromOrderIdDtos(
      List<OrderIdDto> dtos, TableEntity table) {
    if (dtos.isEmpty) {
      return table;
    }
    List<int>? seatQuantityList = [];
    List<String>? extensionList = [];
    String? orderId;
    String? posOrder;
    for (var element in dtos) {
      final idExt = element.idExt?.split('_');
      final posPerSaleCode = element.posPerScode?.split('_');
      orderId = idExt?[0];
      posOrder = posPerSaleCode?[0];
      seatQuantityList.add(int.tryParse(posPerSaleCode?[1] ?? '') ?? 0);
      extensionList.add(idExt?[1] ?? '');
    }
    return TableEntity(
      id: table.id,
      description: table.description,
      openBy:
          (table.openBy?.trim() ?? '').isEmpty ? null : table.openBy?.trim(),
      status: table.status,
      salesCode: table.salesCode,
      extensions: extensionList,
      orderId: orderId,
      seatQuantities: seatQuantityList,
      posOrder: posOrder,
    );
  }
}
