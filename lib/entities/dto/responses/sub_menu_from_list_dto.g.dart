// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sub_menu_from_list_dto.dart';

// **************************************************************************
// XmlSerializableGenerator
// **************************************************************************

void _$SubMenuFromListDtoBuildXmlChildren(
    SubMenuFromListDto instance, XmlBuilder builder,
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
  final seqNum = instance.seqNum;
  final seqNumSerialized = seqNum?.toString();
  builder.element('SeqNum', nest: () {
    if (seqNumSerialized != null) {
      builder.text(seqNumSerialized);
    }
  });
  final runOut = instance.runOut;
  final runOutSerialized = runOut?.toString();
  builder.element('RunOut', nest: () {
    if (runOutSerialized != null) {
      builder.text(runOutSerialized);
    }
  });
}

void _$SubMenuFromListDtoBuildXmlElement(
    SubMenuFromListDto instance, XmlBuilder builder,
    {Map<String, String> namespaces = const {}}) {
  builder.element('SubMenuFromListDto', namespaces: namespaces, nest: () {
    instance.buildXmlChildren(builder, namespaces: namespaces);
  });
}

SubMenuFromListDto _$SubMenuFromListDtoFromXmlElement(XmlElement element) {
  final id = element.getElement('DefaultValue')?.getText();
  final name = element.getElement('Description')?.getText();
  final seqNum = element.getElement('SeqNum')?.getText();
  final runOut = element.getElement('RunOut')?.getText();
  return SubMenuFromListDto(
      id: id,
      name: name,
      seqNum: seqNum != null ? int.parse(seqNum) : null,
      runOut: runOut != null ? int.parse(runOut) : null);
}

List<XmlAttribute> _$SubMenuFromListDtoToXmlAttributes(
    SubMenuFromListDto instance,
    {Map<String, String?> namespaces = const {}}) {
  final attributes = <XmlAttribute>[];
  return attributes;
}

List<XmlNode> _$SubMenuFromListDtoToXmlChildren(SubMenuFromListDto instance,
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
  final seqNum = instance.seqNum;
  final seqNumSerialized = seqNum?.toString();
  final seqNumConstructed = XmlElement(XmlName('SeqNum'), [],
      seqNumSerialized != null ? [XmlText(seqNumSerialized)] : []);
  children.add(seqNumConstructed);
  final runOut = instance.runOut;
  final runOutSerialized = runOut?.toString();
  final runOutConstructed = XmlElement(XmlName('RunOut'), [],
      runOutSerialized != null ? [XmlText(runOutSerialized)] : []);
  children.add(runOutConstructed);
  return children;
}

XmlElement _$SubMenuFromListDtoToXmlElement(SubMenuFromListDto instance,
    {Map<String, String?> namespaces = const {}}) {
  return XmlElement(
      XmlName('SubMenuFromListDto'),
      [
        ...namespaces.toXmlAttributes(),
        ...instance.toXmlAttributes(namespaces: namespaces)
      ],
      instance.toXmlChildren(namespaces: namespaces));
}
