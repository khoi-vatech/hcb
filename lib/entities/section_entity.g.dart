// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'section_entity.dart';

// **************************************************************************
// XmlSerializableGenerator
// **************************************************************************

void _$SectionEntityBuildXmlChildren(SectionEntity instance, XmlBuilder builder,
    {Map<String, String> namespaces = const {}}) {
  final id = instance.id;
  final idSerialized = id;
  builder.element('Section', nest: () {
    if (idSerialized != null) {
      builder.text(idSerialized);
    }
  });
  final name = instance.name;
  final nameSerialized = name;
  builder.element('Description1', nest: () {
    if (nameSerialized != null) {
      builder.text(nameSerialized);
    }
  });
}

void _$SectionEntityBuildXmlElement(SectionEntity instance, XmlBuilder builder,
    {Map<String, String> namespaces = const {}}) {
  builder.element('SectionEntity', namespaces: namespaces, nest: () {
    instance.buildXmlChildren(builder, namespaces: namespaces);
  });
}

SectionEntity _$SectionEntityFromXmlElement(XmlElement element) {
  final id = element.getElement('Section')?.getText();
  final name = element.getElement('Description1')?.getText();
  return SectionEntity(id: id, name: name);
}

List<XmlAttribute> _$SectionEntityToXmlAttributes(SectionEntity instance,
    {Map<String, String?> namespaces = const {}}) {
  final attributes = <XmlAttribute>[];
  return attributes;
}

List<XmlNode> _$SectionEntityToXmlChildren(SectionEntity instance,
    {Map<String, String?> namespaces = const {}}) {
  final children = <XmlNode>[];
  final id = instance.id;
  final idSerialized = id;
  final idConstructed = XmlElement(XmlName('Section'), [],
      idSerialized != null ? [XmlText(idSerialized)] : []);
  children.add(idConstructed);
  final name = instance.name;
  final nameSerialized = name;
  final nameConstructed = XmlElement(XmlName('Description1'), [],
      nameSerialized != null ? [XmlText(nameSerialized)] : []);
  children.add(nameConstructed);
  return children;
}

XmlElement _$SectionEntityToXmlElement(SectionEntity instance,
    {Map<String, String?> namespaces = const {}}) {
  return XmlElement(
      XmlName('SectionEntity'),
      [
        ...namespaces.toXmlAttributes(),
        ...instance.toXmlAttributes(namespaces: namespaces)
      ],
      instance.toXmlChildren(namespaces: namespaces));
}
