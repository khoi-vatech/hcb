import 'package:xml/xml.dart';
import 'package:xml_annotation/xml_annotation.dart' as annotation;

part 'modifier_item_dto.g.dart';

@annotation.XmlRootElement()
@annotation.XmlSerializable()
class ModifierItemDto {
  @annotation.XmlElement(name: 'ItemCode')
  final String? id;

  @annotation.XmlElement(name: 'ModDesc')
  final String? name;

  @annotation.XmlElement(name: 'Quantity')
  final double? quantity;

  @annotation.XmlElement(name: 'ModCode')
  final String? modifierCode;

  @annotation.XmlElement(name: 'UnitPrice')
  final double? price;

  ModifierItemDto({
    this.id,
    this.name,
    this.quantity,
    this.modifierCode,
    this.price,
  });

  void buildXmlChildren(
    XmlBuilder builder, {
    Map<String, String> namespaces = const {},
  }) =>
      _$ModifierItemDtoBuildXmlChildren(
        this,
        builder,
        namespaces: namespaces,
      );

  factory ModifierItemDto.fromXmlElement(XmlElement element) =>
      _$ModifierItemDtoFromXmlElement(element);

  void buildXmlElement(
    XmlBuilder builder, {
    Map<String, String> namespaces = const {},
  }) =>
      _$ModifierItemDtoBuildXmlElement(
        this,
        builder,
        namespaces: namespaces,
      );

  List<XmlAttribute> toXmlAttributes({
    Map<String, String?> namespaces = const {},
  }) =>
      _$ModifierItemDtoToXmlAttributes(
        this,
        namespaces: namespaces,
      );

  List<XmlNode> toXmlChildren({
    Map<String, String?> namespaces = const {},
  }) =>
      _$ModifierItemDtoToXmlChildren(
        this,
        namespaces: namespaces,
      );

  XmlElement toXmlElement({
    Map<String, String?> namespaces = const {},
  }) =>
      _$ModifierItemDtoToXmlElement(
        this,
        namespaces: namespaces,
      );

  @override
  String toString() {
    return 'ModifierItemDto(id: $id, name: $name, quantity: $quantity, modifierCode: $modifierCode, price: $price)';
  }
}
