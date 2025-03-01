// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sub_menu_from_detail_dto.dart';

// **************************************************************************
// XmlSerializableGenerator
// **************************************************************************

void _$SubMenuFromDetailDtoBuildXmlChildren(
    SubMenuFromDetailDto instance, XmlBuilder builder,
    {Map<String, String> namespaces = const {}}) {
  final id = instance.id;
  final idSerialized = id;
  builder.element('ItemCode', nest: () {
    if (idSerialized != null) {
      builder.text(idSerialized);
    }
  });
  final name = instance.name;
  final nameSerialized = name;
  builder.element('RecptDesc', nest: () {
    if (nameSerialized != null) {
      builder.text(nameSerialized);
    }
  });
  final price = instance.price;
  final priceSerialized = price?.toString();
  builder.element('UnitSellPrice', nest: () {
    if (priceSerialized != null) {
      builder.text(priceSerialized);
    }
  });
  final isComboPack = instance.isComboPack;
  final isComboPackSerialized = isComboPack;
  builder.element('ComboPack', nest: () {
    if (isComboPackSerialized != null) {
      builder.text(isComboPackSerialized);
    }
  });
  final weight = instance.weight;
  final weightSerialized = weight;
  builder.element('WeightItem', nest: () {
    if (weightSerialized != null) {
      builder.text(weightSerialized);
    }
  });
  final isPromote = instance.isPromote;
  final isPromoteSerialized = isPromote;
  builder.element('OnPromotion', nest: () {
    if (isPromoteSerialized != null) {
      builder.text(isPromoteSerialized);
    }
  });
  final promote = instance.promote;
  final promoteSerialized = promote?.toString();
  builder.element('PromoPrice', nest: () {
    if (promoteSerialized != null) {
      builder.text(promoteSerialized);
    }
  });
  final canDiscount = instance.canDiscount;
  final canDiscountSerialized = canDiscount;
  builder.element('Discountable', nest: () {
    if (canDiscountSerialized != null) {
      builder.text(canDiscountSerialized);
    }
  });
  final runOut = instance.runOut;
  final runOutSerialized = runOut?.toString();
  builder.element('RunOut', nest: () {
    if (runOutSerialized != null) {
      builder.text(runOutSerialized);
    }
  });
  final tax = instance.tax;
  final taxSerialized = tax?.toString();
  builder.element('Tax', nest: () {
    if (taxSerialized != null) {
      builder.text(taxSerialized);
    }
  });
}

void _$SubMenuFromDetailDtoBuildXmlElement(
    SubMenuFromDetailDto instance, XmlBuilder builder,
    {Map<String, String> namespaces = const {}}) {
  builder.element('SubMenuFromDetailDto', namespaces: namespaces, nest: () {
    instance.buildXmlChildren(builder, namespaces: namespaces);
  });
}

SubMenuFromDetailDto _$SubMenuFromDetailDtoFromXmlElement(XmlElement element) {
  final id = element.getElement('ItemCode')?.getText();
  final name = element.getElement('RecptDesc')?.getText();
  final price = element.getElement('UnitSellPrice')?.getText();
  final isComboPack = element.getElement('ComboPack')?.getText();
  final weight = element.getElement('WeightItem')?.getText();
  final isPromote = element.getElement('OnPromotion')?.getText();
  final promote = element.getElement('PromoPrice')?.getText();
  final canDiscount = element.getElement('Discountable')?.getText();
  final runOut = element.getElement('RunOut')?.getText();
  final tax = element.getElement('Tax')?.getText();
  return SubMenuFromDetailDto(
      id: id,
      name: name,
      price: price != null ? double.parse(price) : null,
      isComboPack: isComboPack,
      weight: weight,
      isPromote: isPromote,
      promote: promote != null ? double.parse(promote) : null,
      canDiscount: canDiscount,
      runOut: runOut != null ? int.parse(runOut) : null,
      tax: tax != null ? double.parse(tax) : null);
}

List<XmlAttribute> _$SubMenuFromDetailDtoToXmlAttributes(
    SubMenuFromDetailDto instance,
    {Map<String, String?> namespaces = const {}}) {
  final attributes = <XmlAttribute>[];
  return attributes;
}

List<XmlNode> _$SubMenuFromDetailDtoToXmlChildren(SubMenuFromDetailDto instance,
    {Map<String, String?> namespaces = const {}}) {
  final children = <XmlNode>[];
  final id = instance.id;
  final idSerialized = id;
  final idConstructed = XmlElement(XmlName('ItemCode'), [],
      idSerialized != null ? [XmlText(idSerialized)] : []);
  children.add(idConstructed);
  final name = instance.name;
  final nameSerialized = name;
  final nameConstructed = XmlElement(XmlName('RecptDesc'), [],
      nameSerialized != null ? [XmlText(nameSerialized)] : []);
  children.add(nameConstructed);
  final price = instance.price;
  final priceSerialized = price?.toString();
  final priceConstructed = XmlElement(XmlName('UnitSellPrice'), [],
      priceSerialized != null ? [XmlText(priceSerialized)] : []);
  children.add(priceConstructed);
  final isComboPack = instance.isComboPack;
  final isComboPackSerialized = isComboPack;
  final isComboPackConstructed = XmlElement(XmlName('ComboPack'), [],
      isComboPackSerialized != null ? [XmlText(isComboPackSerialized)] : []);
  children.add(isComboPackConstructed);
  final weight = instance.weight;
  final weightSerialized = weight;
  final weightConstructed = XmlElement(XmlName('WeightItem'), [],
      weightSerialized != null ? [XmlText(weightSerialized)] : []);
  children.add(weightConstructed);
  final isPromote = instance.isPromote;
  final isPromoteSerialized = isPromote;
  final isPromoteConstructed = XmlElement(XmlName('OnPromotion'), [],
      isPromoteSerialized != null ? [XmlText(isPromoteSerialized)] : []);
  children.add(isPromoteConstructed);
  final promote = instance.promote;
  final promoteSerialized = promote?.toString();
  final promoteConstructed = XmlElement(XmlName('PromoPrice'), [],
      promoteSerialized != null ? [XmlText(promoteSerialized)] : []);
  children.add(promoteConstructed);
  final canDiscount = instance.canDiscount;
  final canDiscountSerialized = canDiscount;
  final canDiscountConstructed = XmlElement(XmlName('Discountable'), [],
      canDiscountSerialized != null ? [XmlText(canDiscountSerialized)] : []);
  children.add(canDiscountConstructed);
  final runOut = instance.runOut;
  final runOutSerialized = runOut?.toString();
  final runOutConstructed = XmlElement(XmlName('RunOut'), [],
      runOutSerialized != null ? [XmlText(runOutSerialized)] : []);
  children.add(runOutConstructed);
  final tax = instance.tax;
  final taxSerialized = tax?.toString();
  final taxConstructed = XmlElement(XmlName('Tax'), [],
      taxSerialized != null ? [XmlText(taxSerialized)] : []);
  children.add(taxConstructed);
  return children;
}

XmlElement _$SubMenuFromDetailDtoToXmlElement(SubMenuFromDetailDto instance,
    {Map<String, String?> namespaces = const {}}) {
  return XmlElement(
      XmlName('SubMenuFromDetailDto'),
      [
        ...namespaces.toXmlAttributes(),
        ...instance.toXmlAttributes(namespaces: namespaces)
      ],
      instance.toXmlChildren(namespaces: namespaces));
}
