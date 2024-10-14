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

  static TableEntity mapFromOrderIdDto(OrderIdDto dto, TableEntity table) {
    final idExt = dto.idExt?.split('_');
    final posPerSaleCode = dto.posPerScode?.split('_');
    return TableEntity(
      id: table.id,
      description: table.description,
      openBy:
          (table.openBy?.trim() ?? '').isEmpty ? null : table.openBy?.trim(),
      status: table.status,
      salesCode: table.salesCode,
      extension: idExt?[1],
      orderId: idExt?[0],
      seatQuantity: int.tryParse(posPerSaleCode?[1] ?? ''),
      posOrder: posPerSaleCode?[0],
    );
  }
}
