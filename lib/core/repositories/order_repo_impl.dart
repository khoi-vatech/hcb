import 'dart:async';
import 'dart:io';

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
import '../../utils/xml_utils.dart';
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
            Uri.parse('${api.fullPath}${api.getOrderId}'),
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
        XmlDocument document = XmlDocument.parse(
          XmlUtils.sanitizeXml(response.body),
        );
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
            Uri.parse('${api.fullPath}${api.getOrders}'),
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
        XmlDocument document = XmlDocument.parse(
          XmlUtils.sanitizeXml(response.body),
        );
        logger.f(document.toXmlString(pretty: true, indent: '  '));
        final List<OrderDto> orders = document
            .findAllElements('Table')
            .map((e) => OrderDto.fromXmlElement(e))
            .toList();

        return right(OrderDtoToEntity.mapFromDtoList(orders));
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
      };
      final body = await XmlBuilderRequest.buildXMLRequestBody(
        SoapAction.sendOrders,
        elementsMap: elements,
      );

      // Log request body XML để dễ dàng kiểm tra lỗi format gửi đi
      logger.d("SendOrder Request XML Body:\n$body");

      // Ghi log đơn hàng chi tiết ra file text dễ đọc
      // String infoLog =
      //     "=== THÔNG TIN ĐƠN HÀNG GỬI ĐI ===\n"
      //     "Bàn: ${orderSendRequestDto.currTable} (Khu vực: ${orderSendRequestDto.currTableGroup ?? 'Không rõ'})\n"
      //     "Mã số đơn: ${orderSendRequestDto.orderNo}\n"
      //     "Mã máy POS: ${orderSendRequestDto.posNo}\n"
      //     "Thu ngân ID: ${orderSendRequestDto.cashierId}\n"
      //     "Số lượng khách: ${orderSendRequestDto.noOfPerson}\n"
      //     "Dữ liệu món ăn chi tiết (dạng gốc):\n${orderSendRequestDto.dataTableString}\n";
      // XmlUtils.writeLogToFile(infoLog);

      final response = await http
          .post(
            Uri.parse('${api.fullPath}${api.sendOrders}'),
            body: body,
            headers: SoapHeader.getHeaderWithAction(SoapAction.sendOrders),
          )
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () => throw TimeoutException(
              'Quá thời gian kết nối với máy chủ (30 giây)! Vui lòng kiểm tra lại mạng.',
              const Duration(seconds: 30),
            ),
          );

      logger.d("SendOrder Response StatusCode: ${response.statusCode}");

      if (response.statusCode == 200) {
        XmlDocument document = XmlDocument.parse(
          XmlUtils.sanitizeXml(response.body),
        );
        logger.f(document.toXmlString(pretty: true, indent: '  '));
        List<String> data = [];
        document.findAllElements('string').forEach((element) {
          data.add(element.innerText);
        });

        if (data.length < 2 || data.first != '0') {
          final errorText =
              "=== LỖI TỪ MÁY CHỦ BÁN HÀNG (API) ===\n"
              "Mã lỗi hệ thống: ${data.isNotEmpty ? data.first : 'Không rõ'}\n"
              "Nội dung lỗi chi tiết: ${data.length > 1 ? data[1] : 'Không có thông báo lỗi'}\n"
              "Nội dung phản hồi thô: ${response.body}\n";
          logger.e(errorText);
          // XmlUtils.writeLogToFile(errorText);

          if (data.length > 1) {
            return left(DataError(data[1], int.tryParse(data.first) ?? 500));
          }
          return left(
            DataError(
              "Không nhận được phản hồi hợp lệ từ máy chủ bán hàng",
              500,
            ),
          );
        }

        // Nếu thành công cũng ghi nhận lịch sử gửi đơn thành công
        // XmlUtils.writeLogToFile(
        //   "=== GỬI ĐƠN HÀNG THÀNH CÔNG ===\nKết quả trả về từ máy chủ: ${data.join(' | ')}\n",
        // );
        return right(data);
      } else {
        // final errorText =
        //     "=== LỖI KẾT NỐI MÁY CHỦ (MẠNG) ===\n"
        //     "Mã lỗi mạng (HTTP Code): ${response.statusCode}\n"
        //     "Nội dung phản hồi lỗi: ${response.body}\n";
        logger.e("Lỗi kết nối máy chủ: ${response.statusCode}");
        // XmlUtils.writeLogToFile(errorText);
        return left(
          DataError(
            "Lỗi kết nối máy chủ (Mã phản hồi: ${response.statusCode})",
            response.statusCode,
          ),
        );
      }
    } catch (e, stackTrace) {
      // final errorText =
      //     "=== LỖI XẢY RA KHI ĐANG GỬI ĐƠN ===\n"
      //     "Chi tiết lỗi: $e\n"
      //     "Vui lòng báo lại cho kỹ thuật viên kiểm tra lỗi này.\n"
      //     "Chi tiết kỹ thuật (StackTrace):\n$stackTrace\n";
      logger.e(
        "Exception caught in sendOrder: $e",
        error: e,
        stackTrace: stackTrace,
      );
      // XmlUtils.writeLogToFile(errorText);

      String errorFriendly = "Lỗi kết nối hoặc hệ thống";
      if (e is TimeoutException) {
        errorFriendly =
            "Quá thời gian kết nối (30 giây) tới máy chủ! Vui lòng kiểm tra lại mạng wifi/4g.";
      } else if (e is SocketException) {
        errorFriendly =
            "Không thể kết nối đến máy chủ! Vui lòng kiểm tra địa chỉ IP máy chủ hoặc mạng wifi.";
      } else {
        errorFriendly = "Lỗi hệ thống: $e";
      }
      return left(DataError(errorFriendly, 500));
    }
  }

  @override
  Future<Either<DataError, String?>> getNewOrderId({String? posId}) async {
    try {
      Map<String, String?> elements = {SoapParameter.pOSId: posId};
      final body = await XmlBuilderRequest.buildXMLRequestBody(
        SoapAction.getNewOrderId,
        elementsMap: elements,
      );
      final response = await http
          .post(
            Uri.parse('${api.fullPath}${api.getNewOrderId}'),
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
        XmlDocument document = XmlDocument.parse(
          XmlUtils.sanitizeXml(response.body),
        );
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
