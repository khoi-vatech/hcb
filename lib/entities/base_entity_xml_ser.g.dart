// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base_entity_xml_ser.dart';

// **************************************************************************
// XmlSerializableGenerator
// **************************************************************************

void _$BaseEntityXmlSerBuildXmlChildren(
    BaseEntityXmlSer instance, XmlBuilder builder,
    {Map<String, String> namespaces = const {}}) {}

void _$BaseEntityXmlSerBuildXmlElement(
    BaseEntityXmlSer instance, XmlBuilder builder,
    {Map<String, String> namespaces = const {}}) {
  builder.element('BaseEntityXmlSer', namespaces: namespaces, nest: () {
    instance.buildXmlChildren(builder, namespaces: namespaces);
  });
}

BaseEntityXmlSer _$BaseEntityXmlSerFromXmlElement(XmlElement element) {
  return BaseEntityXmlSer();
}

List<XmlAttribute> _$BaseEntityXmlSerToXmlAttributes(BaseEntityXmlSer instance,
    {Map<String, String?> namespaces = const {}}) {
  final attributes = <XmlAttribute>[];
  return attributes;
}

List<XmlNode> _$BaseEntityXmlSerToXmlChildren(BaseEntityXmlSer instance,
    {Map<String, String?> namespaces = const {}}) {
  final children = <XmlNode>[];
  return children;
}

XmlElement _$BaseEntityXmlSerToXmlElement(BaseEntityXmlSer instance,
    {Map<String, String?> namespaces = const {}}) {
  return XmlElement(
      XmlName('BaseEntityXmlSer'),
      [
        ...namespaces.toXmlAttributes(),
        ...instance.toXmlAttributes(namespaces: namespaces)
      ],
      instance.toXmlChildren(namespaces: namespaces));
}
