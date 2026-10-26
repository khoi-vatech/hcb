import 'dart:async';
import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:xml/xml.dart';
import '../../entities/data_error.dart';
import '../../entities/xml_builder_request.dart';
import '../../utils/xml_utils.dart';
import '../apis/api_host.dart';
import '../apis/soap_action.dart';
import '../apis/soap_header.dart';
import '../log.dart';
import '../repos/test_connection_repo.dart';
import 'package:http/http.dart' as http;

class TestConnectionRepoImpl implements TestConnectionRepo {
  final ApiHost api;

  TestConnectionRepoImpl({required this.api});

  @override
  Future<Either<DataError, bool>> testConnection({
    String? newHost,
    String? newPath,
  }) async {
    try {
      final body = await XmlBuilderRequest.buildXMLRequestBody(
        SoapAction.isSQLConnected,
      );
      final response = await http
          .post(
            Uri.parse(
              '${(newHost == null) ? api.getHost : '${api.getProtocol}$newHost/'}${(newPath == null) ? api.path : newPath}/${api.subPath}${api.testConnection}',
            ),
            body: body,
            headers: SoapHeader.getHeaderWithAction(SoapAction.isSQLConnected),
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
        bool isSQLConnected = false;
        document.findAllElements('IsSQLConnectedResult').forEach((element) {
          log(element.innerText, name: 'Log Test Connections');
          if (element.innerText == 'true') {
            isSQLConnected = true;
          }
        });
        return isSQLConnected
            ? right(isSQLConnected)
            : left(DataError(false, response.statusCode));
      }
    } catch (e) {
      return left(DataError(false, 500));
    }
    return left(DataError(false, 500));
  }

  @override
  Future<Either<DataError, bool>> checkValidDate() async {
    try {
      final body = await XmlBuilderRequest.buildXMLRequestBody(
        SoapAction.isValidBizDate,
      );
      final response = await http
          .post(
            Uri.parse(
              '${api.fullPath}${api.checkValidDate}',
            ),
            body: body,
            headers: SoapHeader.getHeaderWithAction(SoapAction.isValidBizDate),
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

        return right(document.rootElement.innerText == '1');
      }
    } catch (e) {
      return left(DataError(false, 500));
    }
    return left(DataError(false, 500));
  }
}
