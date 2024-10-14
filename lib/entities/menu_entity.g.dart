// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'menu_entity.dart';

// **************************************************************************
// XmlSerializableGenerator
// **************************************************************************

void _$MenuEntityBuildXmlChildren(MenuEntity instance, XmlBuilder builder,
    {Map<String, String> namespaces = const {}}) {
  final id = instance.id;
  final idSerialized = id;
  builder.element('DefaultValue', nest: () {
    if (idSerialized != null) {
      builder.text(idSerialized);
    }
  });
  final name = instance.name;
  final nameSerialized = name;
  builder.element('Description', nest: () {
    if (nameSerialized != null) {
      builder.text(nameSerialized);
    }
  });
  final bgColorInt = instance.bgColorInt;
  final bgColorIntSerialized = bgColorInt?.toString();
  builder.element('BtnColor', nest: () {
    if (bgColorIntSerialized != null) {
      builder.text(bgColorIntSerialized);
    }
  });
  final fgColorInt = instance.fgColorInt;
  final fgColorIntSerialized = fgColorInt?.toString();
  builder.element('FontColor', nest: () {
    if (fgColorIntSerialized != null) {
      builder.text(fgColorIntSerialized);
    }
  });
}

void _$MenuEntityBuildXmlElement(MenuEntity instance, XmlBuilder builder,
    {Map<String, String> namespaces = const {}}) {
  builder.element('MenuEntity', namespaces: namespaces, nest: () {
    instance.buildXmlChildren(builder, namespaces: namespaces);
  });
}

MenuEntity _$MenuEntityFromXmlElement(XmlElement element) {
  final id = element.getElement('DefaultValue')?.getText();
  final name = element.getElement('Description')?.getText();
  final bgColorInt = element.getElement('BtnColor')?.getText();
  final fgColorInt = element.getElement('FontColor')?.getText();
  return MenuEntity(
      id: id,
      name: name,
      bgColorInt: bgColorInt != null ? int.parse(bgColorInt) : null,
      fgColorInt: fgColorInt != null ? int.parse(fgColorInt) : null);
}

List<XmlAttribute> _$MenuEntityToXmlAttributes(MenuEntity instance,
    {Map<String, String?> namespaces = const {}}) {
  final attributes = <XmlAttribute>[];
  return attributes;
}

List<XmlNode> _$MenuEntityToXmlChildren(MenuEntity instance,
    {Map<String, String?> namespaces = const {}}) {
  final children = <XmlNode>[];
  final id = instance.id;
  final idSerialized = id;
  final idConstructed = XmlElement(XmlName('DefaultValue'), [],
      idSerialized != null ? [XmlText(idSerialized)] : []);
  children.add(idConstructed);
  final name = instance.name;
  final nameSerialized = name;
  final nameConstructed = XmlElement(XmlName('Description'), [],
      nameSerialized != null ? [XmlText(nameSerialized)] : []);
  children.add(nameConstructed);
  final bgColorInt = instance.bgColorInt;
  final bgColorIntSerialized = bgColorInt?.toString();
  final bgColorIntConstructed = XmlElement(XmlName('BtnColor'), [],
      bgColorIntSerialized != null ? [XmlText(bgColorIntSerialized)] : []);
  children.add(bgColorIntConstructed);
  final fgColorInt = instance.fgColorInt;
  final fgColorIntSerialized = fgColorInt?.toString();
  final fgColorIntConstructed = XmlElement(XmlName('FontColor'), [],
      fgColorIntSerialized != null ? [XmlText(fgColorIntSerialized)] : []);
  children.add(fgColorIntConstructed);
  return children;
}

XmlElement _$MenuEntityToXmlElement(MenuEntity instance,
    {Map<String, String?> namespaces = const {}}) {
  return XmlElement(
      XmlName('MenuEntity'),
      [
        ...namespaces.toXmlAttributes(),
        ...instance.toXmlAttributes(namespaces: namespaces)
      ],
      instance.toXmlChildren(namespaces: namespaces));
}
