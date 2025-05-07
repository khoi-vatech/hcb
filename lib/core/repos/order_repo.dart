import 'package:dartz/dartz.dart';

import '../../entities/data_error.dart';
import '../../entities/dto/requests/order_send_request_dto.dart';
import '../../entities/order_entity.dart';
import '../../entities/table_entity.dart';

abstract class OrderRepo {
  Future<Either<DataError, TableEntity?>> getOrderIdByTable(
      {required TableEntity table});
  Future<Either<DataError, List<OrderEntity>?>> getOrders(
      {required TableEntity table});
  Future<Either<DataError, String?>> getNewOrderId({
    String? posId,
  });
  Future<Either<DataError, List<String>?>> sendOrder({
    required OrderSendRequestDto orderSendRequestDto,
  });

  Future<Either<DataError, String>> checkOrder({
    required String orderString,
  });
}
