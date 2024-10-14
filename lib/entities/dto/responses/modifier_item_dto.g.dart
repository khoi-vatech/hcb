// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'modifier_item_dto.dart';

// **************************************************************************
// XmlSerializableGenerator
// **************************************************************************

void _$ModifierItemDtoBuildXmlChildren(
    ModifierItemDto instance, XmlBuilder builder,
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
  builder.element('ModDesc', nest: () {
    if (nameSerialized != null) {
      builder.text(nameSerialized);
    }
  });
  final quantity = instance.quantity;
  final quantitySerialized = quantity?.toString();
  builder.element('Quantity', nest: () {
    if (quantitySerialized != null) {
      builder.text(quantitySerialized);
    }
  });
  final modifierCode = instance.modifierCode;
  final modifierCodeSerialized = modifierCode;
  builder.element('ModCode', nest: () {
    if (modifierCodeSerialized != null) {
      builder.text(modifierCodeSerialized);
    }
  });
  final price = instance.price;
  final priceSerialized = price?.toString();
  builder.element('UnitPrice', nest: () {
    if (priceSerialized != null) {
      builder.text(priceSerialized);
    }
  });
}

void _$ModifierItemDtoBuildXmlElement(
    ModifierItemDto instance, XmlBuilder builder,
    {Map<String, String> namespaces = const {}}) {
  builder.element('ModifierItemDto', namespaces: namespaces, nest: () {
    instance.buildXmlChildren(builder, namespaces: namespaces);
  });
}

ModifierItemDto _$ModifierItemDtoFromXmlElement(XmlElement element) {
  final id = element.getElement('ItemCode')?.getText();
  final name = element.getElement('ModDesc')?.getText();
  final quantity = element.getElement('Quantity')?.getText();
  final modifierCode = element.getElement('ModCode')?.getText();
  final price = element.getElement('UnitPrice')?.getText();
  return ModifierItemDto(
      id: id,
      name: name,
      quantity: quantity != null ? double.parse(quantity) : null,
      modifierCode: modifierCode,
      price: price != null ? double.parse(price) : null);
}

List<XmlAttribute> _$ModifierItemDtoToXmlAttributes(ModifierItemDto instance,
    {Map<String, String?> namespaces = const {}}) {
  final attributes = <XmlAttribute>[];
  return attributes;
}

List<XmlNode> _$ModifierItemDtoToXmlChildren(ModifierItemDto instance,
    {Map<String, String?> namespaces = const {}}) {
  final children = <XmlNode>[];
  final id = instance.id;
  final idSerialized = id;
  final idConstructed = XmlElement(XmlName('ItemCode'), [],
      idSerialized != null ? [XmlText(idSerialized)] : []);
  children.add(idConstructed);
  final name = instance.name;
  final nameSerialized = name;
  final nameConstructed = XmlElement(XmlName('ModDesc'), [],
      nameSerialized != null ? [XmlText(nameSerialized)] : []);
  children.add(nameConstructed);
  final quantity = instance.quantity;
  final quantitySerialized = quantity?.toString();
  final quantityConstructed = XmlElement(XmlName('Quantity'), [],
      quantitySerialized != null ? [XmlText(quantitySerialized)] : []);
  children.add(quantityConstructed);
  final modifierCode = instance.modifierCode;
  final modifierCodeSerialized = modifierCode;
  final modifierCodeConstructed = XmlElement(XmlName('ModCode'), [],
      modifierCodeSerialized != null ? [XmlText(modifierCodeSerialized)] : []);
  children.add(modifierCodeConstructed);
  final price = instance.price;
  final priceSerialized = price?.toString();
  final priceConstructed = XmlElement(XmlName('UnitPrice'), [],
      priceSerialized != null ? [XmlText(priceSerialized)] : []);
  children.add(priceConstructed);
  return children;
}

XmlElement _$ModifierItemDtoToXmlElement(ModifierItemDto instance,
    {Map<String, String?> namespaces = const {}}) {
  return XmlElement(
      XmlName('ModifierItemDto'),
      [
        ...namespaces.toXmlAttributes(),
        ...instance.toXmlAttributes(namespaces: namespaces)
      ],
      instance.toXmlChildren(namespaces: namespaces));
}
