import 'package:xml/xml.dart';
import 'package:xml_annotation/xml_annotation.dart' as annotation;

part 'sub_menu_from_detail_dto.g.dart';

@annotation.XmlRootElement()
@annotation.XmlSerializable()
class SubMenuFromDetailDto {
  @annotation.XmlElement(name: 'ItemCode')
  final String? id;

  @annotation.XmlElement(name: 'RecptDesc')
  final String? name;

  @annotation.XmlElement(name: 'UnitSellPrice')
  final double? price;

  @annotation.XmlElement(name: 'ComboPack')
  final String? isComboPack;

  @annotation.XmlElement(name: 'WeightItem')
  final String? weight;

  @annotation.XmlElement(name: 'OnPromotion')
  final String? isPromote;

  @annotation.XmlElement(name: 'PromoPrice')
  final double? promote;

  @annotation.XmlElement(name: 'Discountable')
  final String? canDiscount;

  @annotation.XmlElement(name: 'RunOut')
  final int? runOut;

  @annotation.XmlElement(name: 'Tax')
  final double? tax;

  SubMenuFromDetailDto({
    this.id,
    this.name,
    this.price,
    this.isComboPack,
    this.weight,
    this.isPromote,
    this.promote,
    this.canDiscount,
    this.runOut,
    this.tax,
  });

  void buildXmlChildren(
    XmlBuilder builder, {
    Map<String, String> namespaces = const {},
  }) =>
      _$SubMenuFromDetailDtoBuildXmlChildren(
        this,
        builder,
        namespaces: namespaces,
      );

  factory SubMenuFromDetailDto.fromXmlElement(XmlElement element) =>
      _$SubMenuFromDetailDtoFromXmlElement(element);

  void buildXmlElement(
    XmlBuilder builder, {
    Map<String, String> namespaces = const {},
  }) =>
      _$SubMenuFromDetailDtoBuildXmlElement(
        this,
        builder,
        namespaces: namespaces,
      );

  List<XmlAttribute> toXmlAttributes({
    Map<String, String?> namespaces = const {},
  }) =>
      _$SubMenuFromDetailDtoToXmlAttributes(
        this,
        namespaces: namespaces,
      );

  List<XmlNode> toXmlChildren({
    Map<String, String?> namespaces = const {},
  }) =>
      _$SubMenuFromDetailDtoToXmlChildren(
        this,
        namespaces: namespaces,
      );

  XmlElement toXmlElement({
    Map<String, String?> namespaces = const {},
  }) =>
      _$SubMenuFromDetailDtoToXmlElement(
        this,
        namespaces: namespaces,
      );

  @override
  String toString() {
    return 'SubMenuFromDetailDto(id: $id, name: $name, price: $price, isComboPack: $isComboPack, weight: $weight, isPromote: $isPromote, promote: $promote, canDiscount: $canDiscount, runOut: $runOut, tax: $tax)';
  }
}
