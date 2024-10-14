import 'package:xml/xml.dart';
import 'package:xml_annotation/xml_annotation.dart' as annotation;

part 'combo_dto.g.dart';

@annotation.XmlRootElement()
@annotation.XmlSerializable()
class ComboDto {
  @annotation.XmlElement(name: 'ComboItem')
  final String? id;

  @annotation.XmlElement(name: 'ItemDesc')
  final String? name;

  @annotation.XmlElement(name: 'Quantity')
  final double? quantity;

  @annotation.XmlElement(name: 'ModClass')
  final String? modifierId;

  @annotation.XmlElement(name: 'Hidden')
  final String? hidden;

  @annotation.XmlElement(name: 'QtyEditable')
  final String? canEditQuantity;

  ComboDto({
    this.id,
    this.name,
    this.quantity,
    this.modifierId,
    this.hidden,
    this.canEditQuantity,
  });

  void buildXmlChildren(
    XmlBuilder builder, {
    Map<String, String> namespaces = const {},
  }) =>
      _$ComboDtoBuildXmlChildren(
        this,
        builder,
        namespaces: namespaces,
      );

  factory ComboDto.fromXmlElement(XmlElement element) =>
      _$ComboDtoFromXmlElement(element);

  void buildXmlElement(
    XmlBuilder builder, {
    Map<String, String> namespaces = const {},
  }) =>
      _$ComboDtoBuildXmlElement(
        this,
        builder,
        namespaces: namespaces,
      );

  List<XmlAttribute> toXmlAttributes({
    Map<String, String?> namespaces = const {},
  }) =>
      _$ComboDtoToXmlAttributes(
        this,
        namespaces: namespaces,
      );

  List<XmlNode> toXmlChildren({
    Map<String, String?> namespaces = const {},
  }) =>
      _$ComboDtoToXmlChildren(
        this,
        namespaces: namespaces,
      );

  XmlElement toXmlElement({
    Map<String, String?> namespaces = const {},
  }) =>
      _$ComboDtoToXmlElement(
        this,
        namespaces: namespaces,
      );

 

  @override
  String toString() {
    return 'ComboDto(id: $id, name: $name, quantity: $quantity, modifierId: $modifierId, hidden: $hidden, canEditQuantity: $canEditQuantity)';
  }
}
