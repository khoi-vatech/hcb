import 'dart:async';
import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:xml/xml.dart';
import '../../entities/data_error.dart';
import '../../entities/xml_builder_request.dart';
import '../apis/api_host.dart';
import '../apis/soap_action.dart';
import '../apis/soap_header.dart';
import '../apis/soap_parameter.dart';
import '../log.dart';
import '../repos/local_storage_repo.dart';
import '../repos/test_connection_repo.dart';
import 'package:http/http.dart' as http;

class TestConnectionRepoImpl implements TestConnectionRepo {
  final ApiHost api;
  final LocalStorageRepo localStorageRepo;
  TestConnectionRepoImpl({
    required this.api,
    required this.localStorageRepo,
  });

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
        XmlDocument document = XmlDocument.parse(response.body);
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
  Future<Either<DataError, List<String>?>> getLoggedUser({
    String? username,
  }) async {
    try {
      final posNo = (await localStorageRepo.getConfig())?.posId ?? '';
      Map<String, String?> elements = {
        SoapParameter.posNo: posNo,
        SoapParameter.cashierID: username,
      };

      final body = await XmlBuilderRequest.buildXMLRequestBody(
        SoapAction.getLoggedUser,
        elementsMap: elements,
      );
      final response = await http
          .post(
            Uri.parse(
              '${api.fullPath}${api.getLoggedUser}',
            ),
            body: body,
            headers: SoapHeader.getHeaderWithAction(SoapAction.getLoggedUser),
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
  Future<Either<DataError, bool?>> setLoggedUser({
    String? username,
  }) async {
    try {
      final posNo = (await localStorageRepo.getConfig())?.posId ?? '';
      Map<String, String?> elements = {
        SoapParameter.posNo: posNo,
        SoapParameter.cashierID: username,
      };

      final body = await XmlBuilderRequest.buildXMLRequestBody(
        SoapAction.setLoggedUser,
        elementsMap: elements,
      );
      final response = await http
          .post(
            Uri.parse(
              '${api.fullPath}${api.setLoggedUser}',
            ),
            body: body,
            headers: SoapHeader.getHeaderWithAction(SoapAction.setLoggedUser),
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
        return right(document.rootElement.innerText == '1');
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
        XmlDocument document = XmlDocument.parse(response.body);
        logger.f(document.toXmlString(pretty: true, indent: '  '));

        return right(document.rootElement.innerText == '1');
      }
    } catch (e) {
      return left(DataError(false, 500));
    }
    return left(DataError(false, 500));
  }
}
