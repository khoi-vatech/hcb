import 'package:xml/xml.dart';
import 'package:xml_annotation/xml_annotation.dart' as annotation;

part 'remark_dto.g.dart';

@annotation.XmlRootElement()
@annotation.XmlSerializable()
class RemarkDto {
  @annotation.XmlElement(name: 'Description')
  final String? name;

  RemarkDto({
    this.name,
  });

  void buildXmlChildren(
    XmlBuilder builder, {
    Map<String, String> namespaces = const {},
  }) =>
      _$RemarkDtoBuildXmlChildren(
        this,
        builder,
        namespaces: namespaces,
      );

  factory RemarkDto.fromXmlElement(XmlElement element) =>
      _$RemarkDtoFromXmlElement(element);

  void buildXmlElement(
    XmlBuilder builder, {
    Map<String, String> namespaces = const {},
  }) =>
      _$RemarkDtoBuildXmlElement(
        this,
        builder,
        namespaces: namespaces,
      );

  List<XmlAttribute> toXmlAttributes({
    Map<String, String?> namespaces = const {},
  }) =>
      _$RemarkDtoToXmlAttributes(
        this,
        namespaces: namespaces,
      );

  List<XmlNode> toXmlChildren({
    Map<String, String?> namespaces = const {},
  }) =>
      _$RemarkDtoToXmlChildren(
        this,
        namespaces: namespaces,
      );

  XmlElement toXmlElement({
    Map<String, String?> namespaces = const {},
  }) =>
      _$RemarkDtoToXmlElement(
        this,
        namespaces: namespaces,
      );

 

 

  @override
  String toString() => 'RemarkDto(name: $name)';
}
