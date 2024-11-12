import 'package:equatable/equatable.dart';

import 'sub_menu_entity.dart';

class OrderEntity extends Equatable {
  final SubMenuEntity? subMenuEntity;
  final int? quantity;
  final String? status;
  final bool isLocal;
  final String? splited;
  const OrderEntity({
    required this.subMenuEntity,
    required this.quantity,
    this.status,
    this.isLocal = true,
    this.splited,
  });

  bool get isCanceled => status != null && status != '1';
  double get total => (subMenuEntity?.price ?? 0) * (quantity ?? 1);
  double get taxAmount => total * (subMenuEntity?.tax ?? 0) / 100;
  double get acturalTotal => total + taxAmount;
  int get totalTaxAmount {
    double totalTaxAmount = taxAmount;
    subMenuEntity?.combos?.forEach((combo) {
      if (combo.modifiers?.isEmpty ?? true) {
        totalTaxAmount +=
            ((combo.quantity ?? 1) * 0 * (subMenuEntity?.tax ?? 0) / 100);
      } else {
        combo.modifiers?.forEach((modifier) {
          totalTaxAmount += ((modifier.quantity ?? 1) *
              (modifier.price ?? 0) *
              (subMenuEntity?.tax ?? 0) /
              100);
        });
      }
    });
    return totalTaxAmount.ceil();
  }

  int get totalPrice {
    double totalPrice = total;
    subMenuEntity?.combos?.forEach((combo) {
      if (combo.modifiers?.isEmpty ?? true) {
        totalPrice += (combo.quantity ?? 1) * 0;
      } else {
        combo.modifiers?.forEach((modifier) {
          totalPrice += (modifier.quantity ?? 1) * (modifier.price ?? 0);
        });
      }
    });
    return totalPrice.ceil();
  }

  OrderEntity copyWith({
    SubMenuEntity? subMenuEntity,
    int? quantity,
    String? status,
    bool? isLocal,
    String? splited,
  }) {
    return OrderEntity(
      subMenuEntity: subMenuEntity ?? this.subMenuEntity,
      quantity: quantity ?? this.quantity,
      isLocal: isLocal ?? this.isLocal,
      status: status,
      splited: splited,
    );
  }

  @override
  List<Object?> get props => [subMenuEntity, quantity, status, isLocal, splited];
}
