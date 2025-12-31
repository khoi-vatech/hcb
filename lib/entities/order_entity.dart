import 'package:equatable/equatable.dart';

import 'sub_menu_entity.dart';

class OrderEntity extends Equatable {
  final SubMenuEntity? subMenuEntity;
  final int? quantity;
  final String? status;
  final bool isLocal;
  final String? splited;
  final DateTime? orderTime;
  final String? userOrder;
  const OrderEntity({
    required this.subMenuEntity,
    required this.quantity,
    this.status,
    this.isLocal = true,
    this.splited,
    this.orderTime,
    this.userOrder,
  });

  bool get isCanceled => status != null && status != '1';
  double get total => (subMenuEntity?.price ?? 0) * (quantity ?? 1);
  double get taxAmount => total * (subMenuEntity?.tax ?? 0) / 100;
  double get acturalTotal => total + taxAmount;
  int get totalTaxAmount {
    double totalTaxAmount = taxAmount;
    subMenuEntity?.combos?.forEach((combo) {
      if (combo.modifiers?.isEmpty ?? true) {
        totalTaxAmount += ((combo.quantity ?? 1) *
            combo.price *
            (subMenuEntity?.tax ?? 0) /
            100);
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
        totalPrice += (combo.quantity ?? 1) * combo.price;
      } else {
        combo.modifiers?.forEach((modifier) {
          totalPrice += (modifier.quantity ?? 1) * (modifier.price ?? 0);
        });
      }
    });
    return totalPrice.ceil();
  }

  int get actualTotalPrice {
    double actualTotalPrice = acturalTotal;
    subMenuEntity?.combos?.forEach((combo) {
      if (combo.modifiers?.isEmpty ?? true) {
        actualTotalPrice += (combo.quantity ?? 1) *
            combo.price *
            (1 + (subMenuEntity?.tax ?? 0) / 100);
      } else {
        combo.modifiers?.forEach((modifier) {
          actualTotalPrice += ((modifier.quantity ?? 1) *
              (modifier.price ?? 0) *
              (1 + (subMenuEntity?.tax ?? 0) / 100));
        });
      }
    });
    return actualTotalPrice.ceil();
  }

  OrderEntity copyWith({
    SubMenuEntity? subMenuEntity,
    int? quantity,
    String? status,
    bool? isLocal,
    String? splited,
    DateTime? orderTime,
    String? userOrder,
  }) {
    return OrderEntity(
      subMenuEntity: subMenuEntity ?? this.subMenuEntity,
      quantity: quantity ?? this.quantity,
      isLocal: isLocal ?? this.isLocal,
      status: status,
      splited: splited,
      orderTime: orderTime,
      userOrder: userOrder,
    );
  }

  @override
  List<Object?> get props => [
        subMenuEntity,
        quantity,
        status,
        isLocal,
        splited,
        orderTime,
        userOrder,
      ];
}
