import 'dart:async';

import 'package:dartz/dartz.dart';
import '../../entities/dto/requests/order_send_request_dto.dart';
import '../../entities/dto/responses/order_id_dto.dart';
import '../../entities/order_entity.dart';
import 'package:http/http.dart' as http;
import 'package:xml/xml.dart';
import '../../entities/data_error.dart';
import '../../entities/dto/responses/order_dto.dart';
import '../../entities/table_entity.dart';
import '../../entities/xml_builder_request.dart';
import '../apis/api_host.dart';
import '../apis/soap_action.dart';
import '../apis/soap_header.dart';
import '../apis/soap_parameter.dart';
import '../log.dart';
import '../mapper/order_dto_to_entity.dart';
import '../mapper/table_dto_to_entity.dart';
import '../repos/order_repo.dart';

class OrderRepoImpl implements OrderRepo {
  final ApiHost api;

  OrderRepoImpl({required this.api});

  @override
  Future<Either<DataError, TableEntity?>> getOrderIdByTable({
    required TableEntity table,
  }) async {
    try {
      final id = table.id;
      Map<String, String?> elements = {
        SoapParameter.posBizDate: '19000101',
        SoapParameter.currentTable: id,
      };
      final body = await XmlBuilderRequest.buildXMLRequestBody(
        SoapAction.getOrderId,
        elementsMap: elements,
      );
      final response = await http
          .post(
            Uri.parse(
              '${api.fullPath}${api.getOrderId}',
            ),
            body: body,
            headers: SoapHeader.getHeaderWithAction(SoapAction.getOrderId),
          )
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () => throw TimeoutException(
              'The connection has timed out, please try again!',
              const Duration(seconds: 30),
            ),
          );
      if (response.statusCode == 200) {
        XmlDocument document = XmlDocument.parse(response.body);
        logger.f(document.toXmlString(pretty: true, indent: '  '));
        final List<OrderIdDto> orderIds = document
            .findAllElements('Table')
            .map((e) => OrderIdDto.fromXmlElement(e))
            .toList();
        return right(TableDtoToEntity.mapFromOrderIdDtos(orderIds, table));
      }
    } catch (e) {
      return left(DataError(false, 500));
    }
    return left(DataError(false, 500));
  }

  @override
  Future<Either<DataError, List<OrderEntity>?>> getOrders({
    required TableEntity table,
  }) async {
    try {
      Map<String, String?> elements = {
        SoapParameter.orderNo: table.orderId,
        SoapParameter.posNo: table.posOrder,
        SoapParameter.extNo: table.extensions?[table.billIndex ?? 0],
      };
      final body = await XmlBuilderRequest.buildXMLRequestBody(
        SoapAction.getOrders,
        elementsMap: elements,
      );
      final response = await http
          .post(
            Uri.parse(
              '${api.fullPath}${api.getOrders}',
            ),
            body: body,
            headers: SoapHeader.getHeaderWithAction(SoapAction.getOrders),
          )
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () => throw TimeoutException(
              'The connection has timed out, please try again!',
              const Duration(seconds: 30),
            ),
          );
      if (response.statusCode == 200) {
        XmlDocument document = XmlDocument.parse(response.body);
        logger.f(document.toXmlString(pretty: true, indent: '  '));
        final List<OrderDto> orders = document
            .findAllElements('Table')
            .map((e) => OrderDto.fromXmlElement(e))
            .toList();

        return right(
          OrderDtoToEntity.mapFromDtoList(orders),
        );
      }
    } catch (e) {
      return left(DataError(false, 500));
    }
    return left(DataError(false, 500));
  }

  @override
  Future<Either<DataError, List<String>?>> sendOrder({
    required OrderSendRequestDto orderSendRequestDto,
  }) async {
    try {
      Map<String, String?> elements = {
        SoapParameter.dataTableString: orderSendRequestDto.dataTableString,
        SoapParameter.sendNewOrder: orderSendRequestDto.sendNewOrder,
        SoapParameter.reSendOrder: orderSendRequestDto.reSendOrder,
        SoapParameter.typeLoad: orderSendRequestDto.typeLoad,
        SoapParameter.posNo: orderSendRequestDto.posNo,
        SoapParameter.orderNo: orderSendRequestDto.orderNo,
        SoapParameter.extNo: orderSendRequestDto.extNo,
        SoapParameter.splited: orderSendRequestDto.splited,
        SoapParameter.currTable: orderSendRequestDto.currTable,
        SoapParameter.posBizDate: orderSendRequestDto.posBizDate,
        SoapParameter.currTableGroup: orderSendRequestDto.currTableGroup,
        SoapParameter.noOfPerson: orderSendRequestDto.noOfPerson,
        SoapParameter.salesCode: orderSendRequestDto.salesCode,
        SoapParameter.cashierID: orderSendRequestDto.cashierId,
        SoapParameter.cashierName: orderSendRequestDto.cashierName,
      };
      final body = await XmlBuilderRequest.buildXMLRequestBody(
        SoapAction.sendOrders,
        elementsMap: elements,
      );
      final response = await http
          .post(
            Uri.parse(
              '${api.fullPath}${api.sendOrders}',
            ),
            body: body,
            headers: SoapHeader.getHeaderWithAction(SoapAction.sendOrders),
          )
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () => throw TimeoutException(
              'The connection has timed out, please try again!',
              const Duration(seconds: 30),
            ),
          );
      logger.f(response.body);
      if (response.statusCode == 200) {
        XmlDocument document = XmlDocument.parse(response.body);
        logger.f(document.toXmlString(pretty: true, indent: '  '));
        List<String> data = [];
        document.findAllElements('string').forEach((element) {
          data.add(element.innerText);
        });
        if (data.length < 2 || data.first != '0') {
          if (data.length > 1) {
            return left(DataError(data[1], int.tryParse(data.first) ?? 500));
          }
          return left(DataError(false, 500));
        }
        return right(data);
      }
    } catch (e) {
      return left(DataError(false, 500));
    }
    return left(DataError(false, 500));
  }

  @override
  Future<Either<DataError, String>> checkOrder({
    required String orderString,
  }) async {
    try {
      Map<String, String?> elements = {SoapParameter.itemList: orderString};
      final body = await XmlBuilderRequest.buildXMLRequestBody(
        SoapAction.checkOrder,
        elementsMap: elements,
      );
      final response = await http
          .post(
            Uri.parse(
              '${api.fullPath}${api.checkOrder}',
            ),
            body: body,
            headers: SoapHeader.getHeaderWithAction(SoapAction.checkOrder),
          )
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () => throw TimeoutException(
              'The connection has timed out, please try again!',
              const Duration(seconds: 30),
            ),
          );
      logger.f(response.body);
      if (response.statusCode == 200) {
        XmlDocument document = XmlDocument.parse(response.body);
        logger.f(document.toXmlString(pretty: true, indent: '  '));
        List<String> data = [];
        document
            .findAllElements('CheckBeforeSendOrderResult')
            .forEach((element) {
          data.add(element.innerText);
        });

        return right(data.join(' '));
      }
    } catch (e) {
      return left(DataError(false, 500));
    }
    return left(DataError(false, 500));
  }

  @override
  Future<Either<DataError, String?>> getNewOrderId({String? posId}) async {
    try {
      Map<String, String?> elements = {
        SoapParameter.pOSId: posId,
      };
      final body = await XmlBuilderRequest.buildXMLRequestBody(
        SoapAction.getNewOrderId,
        elementsMap: elements,
      );
      final response = await http
          .post(
            Uri.parse(
              '${api.fullPath}${api.getNewOrderId}',
            ),
            body: body,
            headers: SoapHeader.getHeaderWithAction(SoapAction.getNewOrderId),
          )
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () => throw TimeoutException(
              'The connection has timed out, please try again!',
              const Duration(seconds: 30),
            ),
          );
      if (response.statusCode == 200) {
        XmlDocument document = XmlDocument.parse(response.body);
        logger.f(document.toXmlString(pretty: true, indent: '  '));
        final String orderId = document.rootElement.innerText;

        return right(orderId);
      }
    } catch (e) {
      return left(DataError(false, 500));
    }
    return left(DataError(false, 500));
  }
}
