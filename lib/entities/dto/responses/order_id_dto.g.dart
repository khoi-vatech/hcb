// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_id_dto.dart';

// **************************************************************************
// XmlSerializableGenerator
// **************************************************************************

void _$OrderIdDtoBuildXmlChildren(OrderIdDto instance, XmlBuilder builder,
    {Map<String, String> namespaces = const {}}) {
  final idExt = instance.idExt;
  final idExtSerialized = idExt;
  builder.element('OrdExt', nest: () {
    if (idExtSerialized != null) {
      builder.text(idExtSerialized);
    }
  });
  final posPerScode = instance.posPerScode;
  final posPerScodeSerialized = posPerScode;
  builder.element('PosPerScode', nest: () {
    if (posPerScodeSerialized != null) {
      builder.text(posPerScodeSerialized);
    }
  });
}

void _$OrderIdDtoBuildXmlElement(OrderIdDto instance, XmlBuilder builder,
    {Map<String, String> namespaces = const {}}) {
  builder.element('OrderIdDto', namespaces: namespaces, nest: () {
    instance.buildXmlChildren(builder, namespaces: namespaces);
  });
}

OrderIdDto _$OrderIdDtoFromXmlElement(XmlElement element) {
  final idExt = element.getElement('OrdExt')?.getText();
  final posPerScode = element.getElement('PosPerScode')?.getText();
  return OrderIdDto(idExt: idExt, posPerScode: posPerScode);
}

List<XmlAttribute> _$OrderIdDtoToXmlAttributes(OrderIdDto instance,
    {Map<String, String?> namespaces = const {}}) {
  final attributes = <XmlAttribute>[];
  return attributes;
}

List<XmlNode> _$OrderIdDtoToXmlChildren(OrderIdDto instance,
    {Map<String, String?> namespaces = const {}}) {
  final children = <XmlNode>[];
  final idExt = instance.idExt;
  final idExtSerialized = idExt;
  final idExtConstructed = XmlElement(XmlName('OrdExt'), [],
      idExtSerialized != null ? [XmlText(idExtSerialized)] : []);
  children.add(idExtConstructed);
  final posPerScode = instance.posPerScode;
  final posPerScodeSerialized = posPerScode;
  final posPerScodeConstructed = XmlElement(XmlName('PosPerScode'), [],
      posPerScodeSerialized != null ? [XmlText(posPerScodeSerialized)] : []);
  children.add(posPerScodeConstructed);
  return children;
}

XmlElement _$OrderIdDtoToXmlElement(OrderIdDto instance,
    {Map<String, String?> namespaces = const {}}) {
  return XmlElement(
      XmlName('OrderIdDto'),
      [
        ...namespaces.toXmlAttributes(),
        ...instance.toXmlAttributes(namespaces: namespaces)
      ],
      instance.toXmlChildren(namespaces: namespaces));
}
