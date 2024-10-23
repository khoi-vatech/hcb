import 'package:equatable/equatable.dart';

import 'package:hcb/entities/modifier_item_entity.dart';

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
  });

  @override
  List<Object?> get props =>
      [id, name, descName, quantity, modifierId, hidden, canEditQuantity, modifiers];

  @override
  String toString() {
    return 'ComboEntity(id: $id, name: $name, descName: $descName, seqNo: $seqNo, quantity: $quantity, modifierId: $modifierId, hidden: $hidden, canEditQuantity: $canEditQuantity, modifiers: $modifiers)';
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
