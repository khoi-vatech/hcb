class TableEntity {
  final String? id;

  final String? description;

  final String? openBy;

  final String? status;

  final String? salesCode;

  final String? orderId;

  final int? seatQuantity;

  final String? extension;

  final String? posOrder;

  String get fullGroupedName {
    final groupedName = '${description != null ? '/' : ''}${description ?? ''}';
    return '${id?.trim()}$groupedName';
  }

  TableEntity({
    this.id,
    this.description,
    this.openBy,
    this.status,
    this.salesCode,
    this.orderId,
    this.seatQuantity,
    this.extension,
    this.posOrder,
  });

  TableEntity copyWith({
    String? id,
    String? description,
    String? openBy,
    String? status,
    String? salesCode,
    String? orderId,
    int? seatQuantity,
    String? extension,
    String? posOrder,
  }) {
    return TableEntity(
      id: id ?? this.id,
      description: description ?? this.description,
      openBy: openBy ?? this.openBy,
      status: status ?? this.status,
      salesCode: salesCode ?? this.salesCode,
      orderId: orderId ?? this.orderId,
      seatQuantity: seatQuantity ?? this.seatQuantity,
      extension: extension ?? this.extension,
      posOrder: posOrder ?? this.posOrder,
    );
  }

  @override
  String toString() {
    return 'TableEntity(id: $id, description: $description, openBy: $openBy, status: $status, salesCode: $salesCode, orderId: $orderId, seatQuantity: $seatQuantity, extension: $extension, posOrder: $posOrder)';
  }
}
