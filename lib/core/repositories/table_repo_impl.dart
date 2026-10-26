import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:xml/xml.dart';
import 'package:http/http.dart' as http;

import '../../entities/data_error.dart';
import '../../entities/dto/requests/moved_table_request_dto.dart';
import '../../entities/dto/responses/table_dto.dart';
import '../../entities/table_entity.dart';
import '../../entities/xml_builder_request.dart';
import '../../utils/xml_utils.dart';
import '../apis/api_host.dart';
import '../apis/soap_action.dart';
import '../apis/soap_header.dart';
import '../apis/soap_parameter.dart';
import '../log.dart';
import '../mapper/table_dto_to_entity.dart';
import '../repos/table_repo.dart';

class TableRepoImpl implements TableRepo {
  final ApiHost api;

  TableRepoImpl({required this.api});

  @override
  Future<Either<DataError, List<TableEntity>?>> getTables({String? id}) async {
    try {
      Map<String, String?> elements = {SoapParameter.section: id};
      XmlBuilder bodyBuilder = XmlBuilder();
      bodyBuilder.element(
        SoapAction.getTableBySection,
        nest: () {
          bodyBuilder.attribute(SoapAction.xmlns, SoapAction.domain);
          bodyBuilder.element(SoapParameter.section, nest: id);
        },
      );
      final body = await XmlBuilderRequest.buildXMLRequestBody(
        SoapAction.getTableBySection,
        elementsMap: elements,
      );
      final response = await http
          .post(
            Uri.parse('${api.fullPath}${api.getTablesBySection}'),
            body: body,
            headers: SoapHeader.getHeaderWithAction(
              SoapAction.getTableBySection,
            ),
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
        final List<TableDto> tables = document
            .findAllElements('Table')
            .map((doc) => TableDto.fromXmlElement(doc))
            .toList();
        return right(
          tables.map((table) => TableDtoToEntity.mapFromDto(table)).toList(),
        );
      }
    } catch (e) {
      return left(DataError(false, 500));
    }
    return left(DataError(false, 500));
  }

  @override
  Future<Either<DataError, bool>> openTable({
    TableEntity? table,
    bool isOpen = true,
    String? cashierId,
  }) async {
    try {
      Map<String, String?> elements = {
        SoapParameter.tableStatus: isOpen ? 'Open' : '',
        SoapParameter.cashierID: cashierId,
        SoapParameter.currentTable: table?.id,
      };
      final body = await XmlBuilderRequest.buildXMLRequestBody(
        SoapAction.openTable,
        elementsMap: elements,
      );
      final response = await http
          .post(
            Uri.parse('${api.fullPath}${api.openTable}'),
            body: body,
            headers: SoapHeader.getHeaderWithAction(SoapAction.openTable),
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

        return right(true);
      }
    } catch (e) {
      return left(DataError(false, 500));
    }
    return left(DataError(false, 500));
  }

  @override
  Future<Either<DataError, bool>> moveTable({
    required MovedTableRequestDto request,
  }) async {
    try {
      Map<String, String?> elements = {
        SoapParameter.currTable: request.currTable,
        SoapParameter.moveTable: request.moveTable,
        SoapParameter.currTableGroup: request.currTableGroup,
        SoapParameter.posNo: request.posNo,
        SoapParameter.orderNo: request.orderNo,
        SoapParameter.extNo: request.extNo,
        SoapParameter.splited: request.splited,
        SoapParameter.cashierID: request.cashierId,
      };
      final body = await XmlBuilderRequest.buildXMLRequestBody(
        SoapAction.moveTable,
        elementsMap: elements,
      );
      final response = await http
          .post(
            Uri.parse('${api.fullPath}${api.moveTable}'),
            body: body,
            headers: SoapHeader.getHeaderWithAction(SoapAction.moveTable),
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
        if (document.childElements.first.innerText.toLowerCase() == 'ok') {
          return right(true);
        }
        return right(false);
      }
    } catch (e) {
      return left(DataError(false, 500));
    }
    return left(DataError(false, 500));
  }
}
