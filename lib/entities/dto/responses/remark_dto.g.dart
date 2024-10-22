// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'remark_dto.dart';

// **************************************************************************
// XmlSerializableGenerator
// **************************************************************************

void _$RemarkDtoBuildXmlChildren(RemarkDto instance, XmlBuilder builder,
    {Map<String, String> namespaces = const {}}) {
  final name = instance.name;
  final nameSerialized = name;
  builder.element('Description', nest: () {
    if (nameSerialized != null) {
      builder.text(nameSerialized);
    }
  });
}

void _$RemarkDtoBuildXmlElement(RemarkDto instance, XmlBuilder builder,
    {Map<String, String> namespaces = const {}}) {
  builder.element('RemarkDto', namespaces: namespaces, nest: () {
    instance.buildXmlChildren(builder, namespaces: namespaces);
  });
}

RemarkDto _$RemarkDtoFromXmlElement(XmlElement element) {
  final name = element.getElement('Description')?.getText();
  return RemarkDto(name: name);
}

List<XmlAttribute> _$RemarkDtoToXmlAttributes(RemarkDto instance,
    {Map<String, String?> namespaces = const {}}) {
  final attributes = <XmlAttribute>[];
  return attributes;
}

List<XmlNode> _$RemarkDtoToXmlChildren(RemarkDto instance,
    {Map<String, String?> namespaces = const {}}) {
  final children = <XmlNode>[];
  final name = instance.name;
  final nameSerialized = name;
  final nameConstructed = XmlElement(XmlName('Description'), [],
      nameSerialized != null ? [XmlText(nameSerialized)] : []);
  children.add(nameConstructed);
  return children;
}

XmlElement _$RemarkDtoToXmlElement(RemarkDto instance,
    {Map<String, String?> namespaces = const {}}) {
  return XmlElement(
      XmlName('RemarkDto'),
      [
        ...namespaces.toXmlAttributes(),
        ...instance.toXmlAttributes(namespaces: namespaces)
      ],
      instance.toXmlChildren(namespaces: namespaces));
}
