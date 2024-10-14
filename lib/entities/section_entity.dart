import 'package:xml/xml.dart';
import 'package:xml_annotation/xml_annotation.dart' as annotation;

part 'section_entity.g.dart';

@annotation.XmlRootElement()
@annotation.XmlSerializable()
class SectionEntity {
  @annotation.XmlElement(name: 'Section')
  final String? id;
  @annotation.XmlElement(name: 'Description1')
  final String? name;

  SectionEntity({
    this.id,
    this.name,
  });
  
  void buildXmlChildren(
    XmlBuilder builder, {
    Map<String, String> namespaces = const {},
  }) =>
      _$SectionEntityBuildXmlChildren(
        this,
        builder,
        namespaces: namespaces,
      );

  factory SectionEntity.fromXmlElement(XmlElement element) =>
      _$SectionEntityFromXmlElement(element);

  void buildXmlElement(
    XmlBuilder builder, {
    Map<String, String> namespaces = const {},
  }) =>
      _$SectionEntityBuildXmlElement(
        this,
        builder,
        namespaces: namespaces,
      );

  List<XmlAttribute> toXmlAttributes({
    Map<String, String?> namespaces = const {},
  }) =>
      _$SectionEntityToXmlAttributes(
        this,
        namespaces: namespaces,
      );

  List<XmlNode> toXmlChildren({
    Map<String, String?> namespaces = const {},
  }) =>
      _$SectionEntityToXmlChildren(
        this,
        namespaces: namespaces,
      );

  XmlElement toXmlElement({
    Map<String, String?> namespaces = const {},
  }) =>
      _$SectionEntityToXmlElement(
        this,
        namespaces: namespaces,
      );
}
