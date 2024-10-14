import 'package:xml/xml.dart';
import 'package:xml_annotation/xml_annotation.dart' as annotation;

part 'table_dto.g.dart';

@annotation.XmlRootElement()
@annotation.XmlSerializable()
class TableDto {
  @annotation.XmlElement(name: 'TableNo')
  final String? id;

  @annotation.XmlElement(name: 'Description2')
  final String? description;

  @annotation.XmlElement(name: 'OpenBy')
  final String? openBy;

  @annotation.XmlElement(name: 'Status')
  final String? status;

  @annotation.XmlElement(name: 'SalesCode')
  final String? salesCode;

  String get fullGroupedName {
    final groupedName = '${description != null ? '/' : ''}${description ?? ''}';
    return '${id?.trim()}$groupedName';
  }

  TableDto({
    this.id,
    this.description,
    this.openBy,
    this.status,
    this.salesCode,
  });

  TableDto.fromJson(Map<String, dynamic> json)
      : id = json['id'],
        description = json['description'],
        openBy = json['OpenBy'],
        status = json['status'],
        salesCode = json['SalesCode'];

  Map<String, dynamic> toJson() => {
        'id': id,
        'description': description,
        'OpenBy': openBy,
        'status': status,
        'SalesCode': salesCode,
      };

  TableDto copyWith({
    String? id,
    String? description,
    String? openBy,
    String? status,
    String? salesCode,
  }) {
    return TableDto(
      id: id ?? this.id,
      description: description ?? this.description,
      openBy: openBy ?? this.openBy,
      status: status ?? this.status,
      salesCode: salesCode ?? this.salesCode,
    );
  }

  void buildXmlChildren(
    XmlBuilder builder, {
    Map<String, String> namespaces = const {},
  }) =>
      _$TableDtoBuildXmlChildren(
        this,
        builder,
        namespaces: namespaces,
      );

  factory TableDto.fromXmlElement(XmlElement element) =>
      _$TableDtoFromXmlElement(element);

  void buildXmlElement(
    XmlBuilder builder, {
    Map<String, String> namespaces = const {},
  }) =>
      _$TableDtoBuildXmlElement(
        this,
        builder,
        namespaces: namespaces,
      );

  List<XmlAttribute> toXmlAttributes({
    Map<String, String?> namespaces = const {},
  }) =>
      _$TableDtoToXmlAttributes(
        this,
        namespaces: namespaces,
      );

  List<XmlNode> toXmlChildren({
    Map<String, String?> namespaces = const {},
  }) =>
      _$TableDtoToXmlChildren(
        this,
        namespaces: namespaces,
      );

  XmlElement toXmlElement({
    Map<String, String?> namespaces = const {},
  }) =>
      _$TableDtoToXmlElement(
        this,
        namespaces: namespaces,
      );
}
