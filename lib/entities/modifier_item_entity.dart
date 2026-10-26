import 'package:equatable/equatable.dart';

class ModifierItemEntity extends Equatable {
  final String? id;
  final double? quantity;
  final String? modifierCode;
  final String? name;
  final String? descName;
  final double? price;
  final String? remark;
  final int? seqNo;

  const ModifierItemEntity({
    this.id,
    this.quantity,
    this.modifierCode,
    this.name,
    this.descName,
    this.price,
    this.remark,
    this.seqNo,
  });

  ModifierItemEntity copyWith({
    String? id,
    double? quantity,
    String? modifierCode,
    String? name,
    String? descName,
    double? price,
    String? remark,
    int? seqNo,
  }) {
    return ModifierItemEntity(
      id: id ?? this.id,
      quantity: quantity ?? this.quantity,
      modifierCode: modifierCode ?? this.modifierCode,
      name: name ?? this.name,
      descName: descName ?? this.descName,
      price: price ?? this.price,
      remark: remark ?? this.remark,
      seqNo: seqNo ?? this.seqNo,
    );
  }

  @override
  List<Object?> get props => [
    id,
    quantity,
    modifierCode,
    name,
    descName,
    price,
    remark,
  ];
}
