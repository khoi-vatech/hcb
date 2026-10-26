import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:xml/xml.dart';
import '../mapper/remark_dto_to_entity.dart';
import '../../entities/dto/responses/remark_dto.dart';
import '../../entities/data_error.dart';
import '../../entities/remark_entity.dart';
import '../../entities/xml_builder_request.dart';
import '../../utils/xml_utils.dart';
import '../apis/api_host.dart';
import '../apis/soap_action.dart';
import '../apis/soap_header.dart';
import '../apis/soap_parameter.dart';
import '../log.dart';
import '../repos/remark_repo.dart';

class RemarkRepoImpl implements RemarkRepo {
  final ApiHost api;

  RemarkRepoImpl({
    required this.api,
  });

  @override
  Future<Either<DataError, List<RemarkEntity>?>> getRemarks(
      {required String subMenuId}) async {
    try {
      Map<String, String?> elements = {
        SoapParameter.itemcode: subMenuId,
      };
      final body = await XmlBuilderRequest.buildXMLRequestBody(
        SoapAction.getRemarks,
        elementsMap: elements,
      );
      final response = await http
          .post(
            Uri.parse(
              '${api.fullPath}${api.getRemarks}',
            ),
            body: body,
            headers: SoapHeader.getHeaderWithAction(SoapAction.getRemarks),
          )
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () => throw TimeoutException(
              'The connection has timed out, please try again!',
              const Duration(seconds: 30),
            ),
          );
      if (response.statusCode == 200) {
        XmlDocument document = XmlDocument.parse(XmlUtils.sanitizeXml(response.body));
        logger.f(document.toXmlString(pretty: true, indent: '  '));
        final List<RemarkEntity> remarks = document
            .findAllElements('Table')
            .map((doc) => RemarkDto.fromXmlElement(doc))
            .toList()
            .map((dto) => RemarkDtoToEntity.mapFromDto(dto))
            .toList();
        return right(remarks);
      }
      return left(DataError(false, 500));
    } catch (e) {
      return left(DataError(false, 500));
    }
  }
}
