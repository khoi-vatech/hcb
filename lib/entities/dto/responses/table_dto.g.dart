// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'table_dto.dart';

// **************************************************************************
// XmlSerializableGenerator
// **************************************************************************

void _$TableDtoBuildXmlChildren(TableDto instance, XmlBuilder builder,
    {Map<String, String> namespaces = const {}}) {
  final id = instance.id;
  final idSerialized = id;
  builder.element('TableNo', nest: () {
    if (idSerialized != null) {
      builder.text(idSerialized);
    }
  });
  final description = instance.description;
  final descriptionSerialized = description;
  builder.element('Description2', nest: () {
    if (descriptionSerialized != null) {
      builder.text(descriptionSerialized);
    }
  });
  final openBy = instance.openBy;
  final openBySerialized = openBy;
  builder.element('OpenBy', nest: () {
    if (openBySerialized != null) {
      builder.text(openBySerialized);
    }
  });
  final status = instance.status;
  final statusSerialized = status;
  builder.element('Status', nest: () {
    if (statusSerialized != null) {
      builder.text(statusSerialized);
    }
  });
  final salesCode = instance.salesCode;
  final salesCodeSerialized = salesCode;
  builder.element('SalesCode', nest: () {
    if (salesCodeSerialized != null) {
      builder.text(salesCodeSerialized);
    }
  });
}

void _$TableDtoBuildXmlElement(TableDto instance, XmlBuilder builder,
    {Map<String, String> namespaces = const {}}) {
  builder.element('TableDto', namespaces: namespaces, nest: () {
    instance.buildXmlChildren(builder, namespaces: namespaces);
  });
}

TableDto _$TableDtoFromXmlElement(XmlElement element) {
  final id = element.getElement('TableNo')?.getText();
  final description = element.getElement('Description2')?.getText();
  final openBy = element.getElement('OpenBy')?.getText();
  final status = element.getElement('Status')?.getText();
  final salesCode = element.getElement('SalesCode')?.getText();
  return TableDto(
      id: id,
      description: description,
      openBy: openBy,
      status: status,
      salesCode: salesCode);
}

List<XmlAttribute> _$TableDtoToXmlAttributes(TableDto instance,
    {Map<String, String?> namespaces = const {}}) {
  final attributes = <XmlAttribute>[];
  return attributes;
}

List<XmlNode> _$TableDtoToXmlChildren(TableDto instance,
    {Map<String, String?> namespaces = const {}}) {
  final children = <XmlNode>[];
  final id = instance.id;
  final idSerialized = id;
  final idConstructed = XmlElement(XmlName('TableNo'), [],
      idSerialized != null ? [XmlText(idSerialized)] : []);
  children.add(idConstructed);
  final description = instance.description;
  final descriptionSerialized = description;
  final descriptionConstructed = XmlElement(XmlName('Description2'), [],
      descriptionSerialized != null ? [XmlText(descriptionSerialized)] : []);
  children.add(descriptionConstructed);
  final openBy = instance.openBy;
  final openBySerialized = openBy;
  final openByConstructed = XmlElement(XmlName('OpenBy'), [],
      openBySerialized != null ? [XmlText(openBySerialized)] : []);
  children.add(openByConstructed);
  final status = instance.status;
  final statusSerialized = status;
  final statusConstructed = XmlElement(XmlName('Status'), [],
      statusSerialized != null ? [XmlText(statusSerialized)] : []);
  children.add(statusConstructed);
  final salesCode = instance.salesCode;
  final salesCodeSerialized = salesCode;
  final salesCodeConstructed = XmlElement(XmlName('SalesCode'), [],
      salesCodeSerialized != null ? [XmlText(salesCodeSerialized)] : []);
  children.add(salesCodeConstructed);
  return children;
}

XmlElement _$TableDtoToXmlElement(TableDto instance,
    {Map<String, String?> namespaces = const {}}) {
  return XmlElement(
      XmlName('TableDto'),
      [
        ...namespaces.toXmlAttributes(),
        ...instance.toXmlAttributes(namespaces: namespaces)
      ],
      instance.toXmlChildren(namespaces: namespaces));
}
