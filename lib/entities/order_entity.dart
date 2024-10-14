import 'package:equatable/equatable.dart';

import 'sub_menu_entity.dart';

class OrderEntity extends Equatable {
  final SubMenuEntity? subMenuEntity;
  final int? quantity;
  final String? status;
  final bool isLocal;
  const OrderEntity({
    required this.subMenuEntity,
    required this.quantity,
    this.status,
    this.isLocal = true,
  });

  double get total => (subMenuEntity?.price ?? 0) * (quantity ?? 1);
  double get taxAmount => total * 8 / 100;
  double get acturalTotal =>
      status != null && status != '1' ? 0 : total + taxAmount * (quantity ?? 1);

  OrderEntity copyWith({
    SubMenuEntity? subMenuEntity,
    int? quantity,
    String? status,
    bool? isLocal,
  }) {
    return OrderEntity(
      subMenuEntity: subMenuEntity ?? this.subMenuEntity,
      quantity: quantity ?? this.quantity,
      isLocal: isLocal ?? this.isLocal,
      status: status,
    );
  }

  @override
  List<Object?> get props => [subMenuEntity, quantity, status, isLocal];
}
