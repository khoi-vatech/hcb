import 'package:equatable/equatable.dart';
import 'modifier_item_entity.dart';

class ComboEntity extends Equatable {
  final String? id;
  final String? name;
  final String? descName;
  final int? quantity;
  final String? modifierId;
  final bool? hidden;
  final bool? canEditQuantity;
  final List<ModifierItemEntity>? modifiers;
  final int? seqNo;
  final String? remark;
  final double price;
  const ComboEntity({
    this.id,
    this.name,
    this.descName,
    this.quantity,
    this.modifierId,
    this.hidden,
    this.canEditQuantity,
    this.modifiers,
    this.seqNo,
    this.remark,
    this.price = 0,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        descName,
        quantity,
        modifierId,
        hidden,
        canEditQuantity,
        modifiers,
        remark,
        price,
      ];

  @override
  String toString() {
    return 'ComboEntity(id: $id, name: $name, descName: $descName, seqNo: $seqNo, quantity: $quantity, price: $price, modifierId: $modifierId, hidden: $hidden, canEditQuantity: $canEditQuantity, modifiers: $modifiers, remark: $remark)';
  }

  ComboEntity copyWith({
    String? id,
    String? name,
    String? descName,
    int? quantity,
    String? modifierId,
    bool? hidden,
    bool? canEditQuantity,
    List<ModifierItemEntity>? modifiers,
    String? remark,
    double? price,
    int? seqNo,
  }) {
    return ComboEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      descName: descName ?? this.descName,
      quantity: quantity ?? this.quantity,
      modifierId: modifierId ?? this.modifierId,
      hidden: hidden ?? this.hidden,
      canEditQuantity: canEditQuantity ?? this.canEditQuantity,
      modifiers: modifiers ?? this.modifiers,
      remark: remark ?? this.remark,
      price: price ?? this.price,
      seqNo: seqNo ?? this.seqNo,
    );
  }

  bool get isModifiersEmpty {
    bool isEmptyModifiers = modifiers?.isEmpty ?? true;
    bool isModifierQuantityZero =
        modifiers?.every((element) => element.quantity == 0) ?? false;
    return modifierId != null && (isEmptyModifiers || isModifierQuantityZero);
  }
}
