import 'package:xml/xml.dart';
import 'package:xml_annotation/xml_annotation.dart' as annotation;

part 'base_entity_xml_ser.g.dart';

@annotation.XmlRootElement()
@annotation.XmlSerializable()
class BaseEntityXmlSer {
  BaseEntityXmlSer();
  void buildXmlChildren(
    XmlBuilder builder, {
    Map<String, String> namespaces = const {},
  }) =>
      _$BaseEntityXmlSerBuildXmlChildren(
        this,
        builder,
        namespaces: namespaces,
      );

  factory BaseEntityXmlSer.fromXmlElement(XmlElement element) =>
      _$BaseEntityXmlSerFromXmlElement(element);

  void buildXmlElement(
    XmlBuilder builder, {
    Map<String, String> namespaces = const {},
  }) =>
      _$BaseEntityXmlSerBuildXmlElement(
        this,
        builder,
        namespaces: namespaces,
      );

  List<XmlAttribute> toXmlAttributes({
    Map<String, String?> namespaces = const {},
  }) =>
      _$BaseEntityXmlSerToXmlAttributes(
        this,
        namespaces: namespaces,
      );

  List<XmlNode> toXmlChildren({
    Map<String, String?> namespaces = const {},
  }) =>
      _$BaseEntityXmlSerToXmlChildren(
        this,
        namespaces: namespaces,
      );

  XmlElement toXmlElement({
    Map<String, String?> namespaces = const {},
  }) =>
      _$BaseEntityXmlSerToXmlElement(
        this,
        namespaces: namespaces,
      );
}
