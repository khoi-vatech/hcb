import 'package:hcb/entities/combo_entity.dart';

class SubMenuEntity {
  final String? id;
  final String? name;
  final int? seqNo;
  final double? price;
  final String? type;
  final bool? weight;
  final bool? isPromotion;
  final double? promotion;
  final bool? canDiscount;
  final double? tax;
  final List<ComboEntity>? combos;
  final String? remark;

  bool get isCombo => type?.toUpperCase() == 'C';

  SubMenuEntity({
    this.id,
    this.name,
    this.seqNo,
    this.price,
    this.type,
    this.weight,
    this.isPromotion,
    this.promotion,
    this.canDiscount,
    this.tax,
    this.combos,
    this.remark,
  });


  SubMenuEntity copyWith({
    String? id,
    String? name,
    int? seqNo,
    double? price,
    String? type,
    bool? weight,
    bool? isPromotion,
    double? promotion,
    bool? canDiscount,
    double? tax,
    List<ComboEntity>? combos,
    String? remark,
  }) {
    return SubMenuEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      seqNo: seqNo ?? this.seqNo,
      price: price ?? this.price,
      type: type ?? this.type,
      weight: weight ?? this.weight,
      isPromotion: isPromotion ?? this.isPromotion,
      promotion: promotion ?? this.promotion,
      canDiscount: canDiscount ?? this.canDiscount,
      tax: tax ?? this.tax,
      combos: combos ?? this.combos,
      remark: remark ?? this.remark,
    );
  }

  @override
  String toString() {
    return 'SubMenuEntity(id: $id, name: $name, seqNo: $seqNo, price: $price, type: $type, weight: $weight, isPromotion: $isPromotion, promotion: $promotion, canDiscount: $canDiscount, tax: $tax, combos: $combos, remark: $remark)';
  }
}
