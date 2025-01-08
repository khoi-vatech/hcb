import 'package:xml/xml.dart';
import 'package:xml_annotation/xml_annotation.dart' as annotation;

part 'sub_menu_from_list_dto.g.dart';

@annotation.XmlRootElement()
@annotation.XmlSerializable()
class SubMenuFromListDto {
  @annotation.XmlElement(name: 'DefaultValue')
  final String? id;

  @annotation.XmlElement(name: 'Description')
  final String? name;

  @annotation.XmlElement(name: 'SeqNum')
  final int? seqNum;
 
  @annotation.XmlElement(name: 'RunOut')
  final int? runOut;

  SubMenuFromListDto({
    this.id,
    this.name,
    this.seqNum,
    this.runOut,
  });

  void buildXmlChildren(
    XmlBuilder builder, {
    Map<String, String> namespaces = const {},
  }) =>
      _$SubMenuFromListDtoBuildXmlChildren(
        this,
        builder,
        namespaces: namespaces,
      );

  factory SubMenuFromListDto.fromXmlElement(XmlElement element) =>
      _$SubMenuFromListDtoFromXmlElement(element);

  void buildXmlElement(
    XmlBuilder builder, {
    Map<String, String> namespaces = const {},
  }) =>
      _$SubMenuFromListDtoBuildXmlElement(
        this,
        builder,
        namespaces: namespaces,
      );

  List<XmlAttribute> toXmlAttributes({
    Map<String, String?> namespaces = const {},
  }) =>
      _$SubMenuFromListDtoToXmlAttributes(
        this,
        namespaces: namespaces,
      );

  List<XmlNode> toXmlChildren({
    Map<String, String?> namespaces = const {},
  }) =>
      _$SubMenuFromListDtoToXmlChildren(
        this,
        namespaces: namespaces,
      );

  XmlElement toXmlElement({
    Map<String, String?> namespaces = const {},
  }) =>
      _$SubMenuFromListDtoToXmlElement(
        this,
        namespaces: namespaces,
      );
}
