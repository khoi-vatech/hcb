import 'package:xml/xml.dart';
import 'package:xml_annotation/xml_annotation.dart' as annotation;

part 'order_id_dto.g.dart';

@annotation.XmlRootElement()
@annotation.XmlSerializable()
class OrderIdDto {
  @annotation.XmlElement(name: 'OrdExt')
  final String? idExt;

  @annotation.XmlElement(name: 'PosPerScode')
  final String? posPerScode;

  OrderIdDto({
    this.idExt,
    this.posPerScode,
  });

  void buildXmlChildren(
    XmlBuilder builder, {
    Map<String, String> namespaces = const {},
  }) =>
      _$OrderIdDtoBuildXmlChildren(
        this,
        builder,
        namespaces: namespaces,
      );

  factory OrderIdDto.fromXmlElement(XmlElement element) =>
      _$OrderIdDtoFromXmlElement(element);

  void buildXmlElement(
    XmlBuilder builder, {
    Map<String, String> namespaces = const {},
  }) =>
      _$OrderIdDtoBuildXmlElement(
        this,
        builder,
        namespaces: namespaces,
      );

  List<XmlAttribute> toXmlAttributes({
    Map<String, String?> namespaces = const {},
  }) =>
      _$OrderIdDtoToXmlAttributes(
        this,
        namespaces: namespaces,
      );

  List<XmlNode> toXmlChildren({
    Map<String, String?> namespaces = const {},
  }) =>
      _$OrderIdDtoToXmlChildren(
        this,
        namespaces: namespaces,
      );

  XmlElement toXmlElement({
    Map<String, String?> namespaces = const {},
  }) =>
      _$OrderIdDtoToXmlElement(
        this,
        namespaces: namespaces,
      );

 

  

  @override
  String toString() => 'OrderIdDto(idExt: $idExt, posPerScode: $posPerScode)';
}
