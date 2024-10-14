// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_entity.dart';

// **************************************************************************
// XmlSerializableGenerator
// **************************************************************************

void _$UserEntityBuildXmlChildren(UserEntity instance, XmlBuilder builder,
    {Map<String, String> namespaces = const {}}) {
  final id = instance.id;
  final idSerialized = id;
  builder.element('CashierID', nest: () {
    if (idSerialized != null) {
      builder.text(idSerialized);
    }
  });
  final name = instance.name;
  final nameSerialized = name;
  builder.element('CashierName', nest: () {
    if (nameSerialized != null) {
      builder.text(nameSerialized);
    }
  });
  final pwd = instance.pwd;
  final pwdSerialized = pwd;
  builder.element('CashierPwd', nest: () {
    if (pwdSerialized != null) {
      builder.text(pwdSerialized);
    }
  });
  final group = instance.group;
  final groupSerialized = group;
  builder.element('UserGroup', nest: () {
    if (groupSerialized != null) {
      builder.text(groupSerialized);
    }
  });
}

void _$UserEntityBuildXmlElement(UserEntity instance, XmlBuilder builder,
    {Map<String, String> namespaces = const {}}) {
  builder.element('UserEntity', namespaces: namespaces, nest: () {
    instance.buildXmlChildren(builder, namespaces: namespaces);
  });
}

UserEntity _$UserEntityFromXmlElement(XmlElement element) {
  final id = element.getElement('CashierID')?.getText();
  final name = element.getElement('CashierName')?.getText();
  final pwd = element.getElement('CashierPwd')?.getText();
  final group = element.getElement('UserGroup')?.getText();
  return UserEntity(id: id, name: name, pwd: pwd, group: group);
}

List<XmlAttribute> _$UserEntityToXmlAttributes(UserEntity instance,
    {Map<String, String?> namespaces = const {}}) {
  final attributes = <XmlAttribute>[];
  return attributes;
}

List<XmlNode> _$UserEntityToXmlChildren(UserEntity instance,
    {Map<String, String?> namespaces = const {}}) {
  final children = <XmlNode>[];
  final id = instance.id;
  final idSerialized = id;
  final idConstructed = XmlElement(XmlName('CashierID'), [],
      idSerialized != null ? [XmlText(idSerialized)] : []);
  children.add(idConstructed);
  final name = instance.name;
  final nameSerialized = name;
  final nameConstructed = XmlElement(XmlName('CashierName'), [],
      nameSerialized != null ? [XmlText(nameSerialized)] : []);
  children.add(nameConstructed);
  final pwd = instance.pwd;
  final pwdSerialized = pwd;
  final pwdConstructed = XmlElement(XmlName('CashierPwd'), [],
      pwdSerialized != null ? [XmlText(pwdSerialized)] : []);
  children.add(pwdConstructed);
  final group = instance.group;
  final groupSerialized = group;
  final groupConstructed = XmlElement(XmlName('UserGroup'), [],
      groupSerialized != null ? [XmlText(groupSerialized)] : []);
  children.add(groupConstructed);
  return children;
}

XmlElement _$UserEntityToXmlElement(UserEntity instance,
    {Map<String, String?> namespaces = const {}}) {
  return XmlElement(
      XmlName('UserEntity'),
      [
        ...namespaces.toXmlAttributes(),
        ...instance.toXmlAttributes(namespaces: namespaces)
      ],
      instance.toXmlChildren(namespaces: namespaces));
}
