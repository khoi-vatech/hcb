import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:xml/xml.dart';
import '../../entities/data_error.dart';
import '../../entities/user_entity.dart';
import '../../entities/xml_builder_request.dart';
import '../../utils/xml_utils.dart';
import '../apis/api_host.dart';
import '../apis/soap_action.dart';
import '../apis/soap_header.dart';
import '../apis/soap_parameter.dart';
import '../log.dart';
import '../repos/auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  final ApiHost api;
  AuthRepoImpl({
    required this.api,
  });

  @override
  Future<Either<DataError, UserEntity>> login({
    required String username,
    required String password,
  }) async {
    try {
      Map<String, String?> elements = {
        SoapParameter.username: username,
        SoapParameter.password: password,
      };

      final body = await XmlBuilderRequest.buildXMLRequestBody(
        SoapAction.getUser,
        elementsMap: elements,
      );
      final response = await http
          .post(
            Uri.parse(
              '${api.fullPath}${api.login}',
            ),
            body: body,
            headers: SoapHeader.getHeaderWithAction(SoapAction.getUser),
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
        final user = UserEntity.fromXmlElement(
          document.findAllElements('Table').first,
        );
        return right(user);
      }
    } catch (e) {
      return left(DataError(false, 500));
    }
    return left(DataError(false, 500));
  }
}
