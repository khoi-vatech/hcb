import 'dart:convert';

import 'package:xml/xml.dart';
import 'package:xml_annotation/xml_annotation.dart' as annotation;

part 'user_entity.g.dart';

@annotation.XmlRootElement()
@annotation.XmlSerializable()
class UserEntity {
  @annotation.XmlElement(name: 'CashierID')
  final String? id;

  @annotation.XmlElement(name: 'CashierName')
  final String? name;

  @annotation.XmlElement(name: 'CashierPwd')
  final String? pwd;

  @annotation.XmlElement(name: 'UserGroup')
  final String? group;

  UserEntity({
    this.id,
    this.name,
    this.pwd,
    this.group,
  });

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    if (id != null) {
      result.addAll({'id': id});
    }
    if (name != null) {
      result.addAll({'name': name});
    }
    if (pwd != null) {
      result.addAll({'pwd': pwd});
    }
    if (group != null) {
      result.addAll({'group': group});
    }

    return result;
  }

  factory UserEntity.fromMap(Map<String, dynamic> map) {
    return UserEntity(
      id: map['id'],
      name: map['name'],
      pwd: map['pwd'],
      group: map['group'],
    );
  }

  String toJson() => json.encode(toMap());

  factory UserEntity.fromJson(String source) =>
      UserEntity.fromMap(json.decode(source));

  UserEntity copyWith({
    String? id,
    String? name,
    String? pwd,
    String? group,
  }) {
    return UserEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      pwd: pwd ?? this.pwd,
      group: group ?? this.group,
    );
  }

  void buildXmlChildren(
    XmlBuilder builder, {
    Map<String, String> namespaces = const {},
  }) =>
      _$UserEntityBuildXmlChildren(
        this,
        builder,
        namespaces: namespaces,
      );

  factory UserEntity.fromXmlElement(XmlElement element) =>
      _$UserEntityFromXmlElement(element);

  void buildXmlElement(
    XmlBuilder builder, {
    Map<String, String> namespaces = const {},
  }) =>
      _$UserEntityBuildXmlElement(
        this,
        builder,
        namespaces: namespaces,
      );

  List<XmlAttribute> toXmlAttributes({
    Map<String, String?> namespaces = const {},
  }) =>
      _$UserEntityToXmlAttributes(
        this,
        namespaces: namespaces,
      );

  List<XmlNode> toXmlChildren({
    Map<String, String?> namespaces = const {},
  }) =>
      _$UserEntityToXmlChildren(
        this,
        namespaces: namespaces,
      );

  XmlElement toXmlElement({
    Map<String, String?> namespaces = const {},
  }) =>
      _$UserEntityToXmlElement(
        this,
        namespaces: namespaces,
      );

  @override
  String toString() {
    return 'UserEntity(id: $id, name: $name, pwd: $pwd, group: $group)';
  }
}
