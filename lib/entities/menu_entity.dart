import 'package:flutter/material.dart';
import 'package:xml/xml.dart';
import 'package:xml_annotation/xml_annotation.dart' as annotation;
import '../utils/app_extensions.dart';

part 'menu_entity.g.dart';

@annotation.XmlRootElement()
@annotation.XmlSerializable()
class MenuEntity {
  @annotation.XmlElement(name: 'DefaultValue')
  final String? id;

  @annotation.XmlElement(name: 'Description')
  final String? name;

  @annotation.XmlElement(name: 'BtnColor')
  final int? bgColorInt;

  @annotation.XmlElement(name: 'FontColor')
  final int? fgColorInt;

  Color get bgColor => (bgColorInt ?? 0).toColorWithOpaque;
  Color get fgColor => (fgColorInt ?? 0).toColorWithOpaque;
  final GlobalKey key = GlobalKey();

  MenuEntity({
    this.id,
    this.name,
    this.bgColorInt,
    this.fgColorInt,
  });

  void buildXmlChildren(
    XmlBuilder builder, {
    Map<String, String> namespaces = const {},
  }) =>
      _$MenuEntityBuildXmlChildren(
        this,
        builder,
        namespaces: namespaces,
      );

  factory MenuEntity.fromXmlElement(XmlElement element) =>
      _$MenuEntityFromXmlElement(element);

  void buildXmlElement(
    XmlBuilder builder, {
    Map<String, String> namespaces = const {},
  }) =>
      _$MenuEntityBuildXmlElement(
        this,
        builder,
        namespaces: namespaces,
      );

  List<XmlAttribute> toXmlAttributes({
    Map<String, String?> namespaces = const {},
  }) =>
      _$MenuEntityToXmlAttributes(
        this,
        namespaces: namespaces,
      );

  List<XmlNode> toXmlChildren({
    Map<String, String?> namespaces = const {},
  }) =>
      _$MenuEntityToXmlChildren(
        this,
        namespaces: namespaces,
      );

  XmlElement toXmlElement({
    Map<String, String?> namespaces = const {},
  }) =>
      _$MenuEntityToXmlElement(
        this,
        namespaces: namespaces,
      );
}
