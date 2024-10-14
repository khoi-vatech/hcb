// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'combo_dto.dart';

// **************************************************************************
// XmlSerializableGenerator
// **************************************************************************

void _$ComboDtoBuildXmlChildren(ComboDto instance, XmlBuilder builder,
    {Map<String, String> namespaces = const {}}) {
  final id = instance.id;
  final idSerialized = id;
  builder.element('ComboItem', nest: () {
    if (idSerialized != null) {
      builder.text(idSerialized);
    }
  });
  final name = instance.name;
  final nameSerialized = name;
  builder.element('ItemDesc', nest: () {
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
  final modifierId = instance.modifierId;
  final modifierIdSerialized = modifierId;
  builder.element('ModClass', nest: () {
    if (modifierIdSerialized != null) {
      builder.text(modifierIdSerialized);
    }
  });
  final hidden = instance.hidden;
  final hiddenSerialized = hidden;
  builder.element('Hidden', nest: () {
    if (hiddenSerialized != null) {
      builder.text(hiddenSerialized);
    }
  });
  final canEditQuantity = instance.canEditQuantity;
  final canEditQuantitySerialized = canEditQuantity;
  builder.element('QtyEditable', nest: () {
    if (canEditQuantitySerialized != null) {
      builder.text(canEditQuantitySerialized);
    }
  });
}

void _$ComboDtoBuildXmlElement(ComboDto instance, XmlBuilder builder,
    {Map<String, String> namespaces = const {}}) {
  builder.element('ComboDto', namespaces: namespaces, nest: () {
    instance.buildXmlChildren(builder, namespaces: namespaces);
  });
}

ComboDto _$ComboDtoFromXmlElement(XmlElement element) {
  final id = element.getElement('ComboItem')?.getText();
  final name = element.getElement('ItemDesc')?.getText();
  final quantity = element.getElement('Quantity')?.getText();
  final modifierId = element.getElement('ModClass')?.getText();
  final hidden = element.getElement('Hidden')?.getText();
  final canEditQuantity = element.getElement('QtyEditable')?.getText();
  return ComboDto(
      id: id,
      name: name,
      quantity: quantity != null ? double.parse(quantity) : null,
      modifierId: modifierId,
      hidden: hidden,
      canEditQuantity: canEditQuantity);
}

List<XmlAttribute> _$ComboDtoToXmlAttributes(ComboDto instance,
    {Map<String, String?> namespaces = const {}}) {
  final attributes = <XmlAttribute>[];
  return attributes;
}

List<XmlNode> _$ComboDtoToXmlChildren(ComboDto instance,
    {Map<String, String?> namespaces = const {}}) {
  final children = <XmlNode>[];
  final id = instance.id;
  final idSerialized = id;
  final idConstructed = XmlElement(XmlName('ComboItem'), [],
      idSerialized != null ? [XmlText(idSerialized)] : []);
  children.add(idConstructed);
  final name = instance.name;
  final nameSerialized = name;
  final nameConstructed = XmlElement(XmlName('ItemDesc'), [],
      nameSerialized != null ? [XmlText(nameSerialized)] : []);
  children.add(nameConstructed);
  final quantity = instance.quantity;
  final quantitySerialized = quantity?.toString();
  final quantityConstructed = XmlElement(XmlName('Quantity'), [],
      quantitySerialized != null ? [XmlText(quantitySerialized)] : []);
  children.add(quantityConstructed);
  final modifierId = instance.modifierId;
  final modifierIdSerialized = modifierId;
  final modifierIdConstructed = XmlElement(XmlName('ModClass'), [],
      modifierIdSerialized != null ? [XmlText(modifierIdSerialized)] : []);
  children.add(modifierIdConstructed);
  final hidden = instance.hidden;
  final hiddenSerialized = hidden;
  final hiddenConstructed = XmlElement(XmlName('Hidden'), [],
      hiddenSerialized != null ? [XmlText(hiddenSerialized)] : []);
  children.add(hiddenConstructed);
  final canEditQuantity = instance.canEditQuantity;
  final canEditQuantitySerialized = canEditQuantity;
  final canEditQuantityConstructed = XmlElement(
      XmlName('QtyEditable'),
      [],
      canEditQuantitySerialized != null
          ? [XmlText(canEditQuantitySerialized)]
          : []);
  children.add(canEditQuantityConstructed);
  return children;
}

XmlElement _$ComboDtoToXmlElement(ComboDto instance,
    {Map<String, String?> namespaces = const {}}) {
  return XmlElement(
      XmlName('ComboDto'),
      [
        ...namespaces.toXmlAttributes(),
        ...instance.toXmlAttributes(namespaces: namespaces)
      ],
      instance.toXmlChildren(namespaces: namespaces));
}
