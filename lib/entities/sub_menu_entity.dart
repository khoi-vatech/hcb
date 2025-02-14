import 'combo_entity.dart';

class SubMenuEntity {
  final String? id;
  final String? name;
  final String? descName;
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
  final int? runOut;

  bool get isCombo => type?.toUpperCase() == 'C';
  bool get isOpen => type?.toUpperCase() == 'O';

  SubMenuEntity({
    this.id,
    this.name,
    this.descName,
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
    this.runOut = 0,
  });

  SubMenuEntity copyWith({
    String? id,
    String? name,
    String? descName,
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
    int? runOut,
  }) {
    return SubMenuEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      descName: descName ?? this.descName,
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
      runOut: runOut ?? this.runOut,
    );
  }

  @override
  String toString() {
    return 'SubMenuEntity(id: $id, name: $name, descName: $descName, seqNo: $seqNo, price: $price, type: $type, weight: $weight, isPromotion: $isPromotion, promotion: $promotion, canDiscount: $canDiscount, tax: $tax, combos: $combos, remark: $remark, runOut: $runOut)';
  }
}
