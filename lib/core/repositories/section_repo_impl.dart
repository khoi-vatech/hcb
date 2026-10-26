import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:xml/xml.dart';
import 'package:http/http.dart' as http;

import '../../entities/data_error.dart';
import '../../entities/section_entity.dart';
import '../../entities/xml_builder_request.dart';
import '../../utils/xml_utils.dart';
import '../apis/api_host.dart';
import '../apis/soap_action.dart';
import '../apis/soap_header.dart';
import '../log.dart';
import '../repos/section_repo.dart';

class SectionRepoImpl implements SectionRepo {
  final ApiHost api;

  SectionRepoImpl({required this.api});

  @override
  Future<Either<DataError, List<SectionEntity>?>> getSections() async {
    try {
      final body =
          await XmlBuilderRequest.buildXMLRequestBody(SoapAction.getSections);
      final response = await http
          .post(
            Uri.parse(
              '${api.fullPath}${api.getSections}',
            ),
            body: body,
            headers: SoapHeader.getHeaderWithAction(SoapAction.getSections),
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
        final List<SectionEntity> sections = document
            .findAllElements('Table')
            .map((doc) => SectionEntity.fromXmlElement(doc))
            .toList();
        return right(sections);
      }
    } catch (e) {
      return left(DataError(false, 500));
    }
    return left(DataError(false, 500));
  }
}
