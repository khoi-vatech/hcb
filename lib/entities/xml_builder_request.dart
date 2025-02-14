import '../utils/app_extensions.dart';
import 'package:xml/xml.dart';
import 'package:xml_map_converter/xml_map_converter.dart';

import '../core/apis/soap_action.dart';

class XmlBuilderRequest {
  static XmlBuilder get buildXMLRequest {
    XmlBuilder builder = XmlBuilder();
    builder.element('soap:Envelope', nest: () {
      builder.attribute(
          'xmlns:xsi', 'http://www.w3.org/2001/XMLSchema-instance');
      builder.attribute('xmlns:xsd', 'http://www.w3.org/2001/XMLSchema');
      builder.attribute(
          'xmlns:soap', 'http://schemas.xmlsoap.org/soap/envelope/');
      builder.element('soap:Body', nest: () {});
    });
    return builder;
  }

  static Future<String?> buildXMLRequestBody(
    String rootElement, {
    Map<String, String?>? elementsMap,
  }) async {
    XmlBuilder bodyBuilder = XmlBuilder();
    // Add the root element to the body with the namespace
    bodyBuilder.element(rootElement, nest: () {
      bodyBuilder.attribute(SoapAction.xmlns, SoapAction.domain);
      // Add the elements to the body
      elementsMap?.forEach(
        (key, value) => bodyBuilder.element(key, nest: value),
      );
    });
    // Transform the body into a map and replace the nested elements with the actual values
    final bodyMap =
        (await Xml2Map(bodyBuilder.buildDocument().toXmlString()).transform());
    final bodyString = bodyMap.toStringOrder;
    // Replace the nested elements with the actual values
    Xml2Map xml2map = Xml2Map(buildXMLRequest.buildDocument().toXmlString());
    var mapper = await xml2map.transform();
    mapper = mapper?.map((key, value) {
      String newValue;
      if (value is Map<String, dynamic>?) {
        newValue = value.toStringOrder ?? '';
      } else {
        newValue = value.toString();
      }
      if (newValue[newValue.length - 2] == '~') {
        newValue = newValue.substring(0, newValue.length - 2);
      }
      final body = newValue.split('~').last;
      final newBody = body.replaceAll('{}', bodyString ?? '');
      final mappedValue = newValue.replaceAll(body, newBody);
      return MapEntry(key, mappedValue);
    });
    // Convert the map back to an XML string
    if (mapper == null) {
      return null;
    }
    mapper = mapper.map((key, value) {
      return MapEntry(key, parseStringToMap(value));
    });
    return convertMapToXml(mapper);
  }

  static Map<String, dynamic> parseStringToMap(String inputStr) {
    // Remove the outermost braces if they exist
    if (inputStr.startsWith('{') && inputStr.endsWith('}')) {
      inputStr = inputStr.substring(1, inputStr.length - 1).trim();
    }
    // Split input into key-value pairs, handling commas outside of nested braces
    final parts = <String>[];
    final result = <String, dynamic>{};

    int braceCounter = 0;
    StringBuffer currentPart = StringBuffer();

    // Split the input into parts while tracking nested braces
    for (int i = 0; i < inputStr.length; i++) {
      final char = inputStr[i];

      if (char == '{') {
        braceCounter++;
      } else if (char == '}') {
        braceCounter--;
      }
      // Add the current character to the current part
      if (char == '~' && braceCounter == 0) {
        // Split only if outside nested braces
        parts.add(currentPart.toString().trim());
        currentPart.clear();
      } else {
        currentPart.write(char);
      }
    }
    // Add the last part
    parts.add(currentPart.toString().trim());
    parts.removeWhere((element) => element.isEmpty);
    // Parse key-value pairs into a map
    for (var part in parts) {
      final keyValue = part.split(RegExp(r': (?!//)'));
      // Remove leading and trailing whitespace from the key and value
      final key = keyValue[0].trim();
      dynamic value = keyValue[1].trim();
      if (value == '{}') value = '';
      // Recursively parse nested maps
      if (keyValue.length > 2) {
        keyValue.removeAt(0);
        String valueString = keyValue.join(': ');
        value = parseStringToMap(valueString);
      }
      result[key] = value;
    }
    return result;
  }

  // Function to convert a map into an XML string
  static String convertMapToXml(Map<String, dynamic> map,
      {String? rootElement}) {
    final builder = XmlBuilder();

    void buildXml(String key, dynamic value) {
      if (value is Map<String, dynamic>) {
        // Handle elements with attributes and nested elements
        builder.element(key, nest: () {
          value.forEach((nestedKey, nestedValue) {
            if (nestedKey.startsWith('@')) {
              // Handle attributes
              builder.attribute(nestedKey.substring(1), nestedValue);
            } else {
              // Recursively handle nested elements or text
              buildXml(nestedKey, nestedValue);
            }
          });
        });
      } else {
        // Handle elements with simple text content
        builder.element(key, nest: value);
      }
    }

    if (rootElement != null) {
      builder.element(rootElement, nest: () {
        map.forEach((key, value) {
          if (key.startsWith('@')) {
            // Add attributes to the root element
            builder.attribute(key.substring(1), value);
          } else {
            // Handle nested elements
            buildXml(key, value);
          }
        });
      });
    } else {
      // Start building the XML from the root of the map
      map.forEach((key, value) {
        buildXml(key, value);
      });
    }

    // Return the XML string
    return builder.buildDocument().toXmlString();
  }
}
