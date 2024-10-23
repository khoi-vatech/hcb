class TableEntity {
  final String? id;

  final String? description;

  final String? openBy;

  final String? status;

  final String? salesCode;

  final String? orderId;

  final List<int>? seatQuantities;

  final List<String>? extensions;

  final String? posOrder;

  final int? billIndex;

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
    this.seatQuantities,
    this.extensions,
    this.posOrder,
    this.billIndex,
  });

  TableEntity copyWith({
    String? id,
    String? description,
    String? openBy,
    String? status,
    String? salesCode,
    String? orderId,
    List<int>? seatQuantities,
    List<String>? extensions,
    String? posOrder,
    int? billIndex,
  }) {
    return TableEntity(
      id: id ?? this.id,
      description: description ?? this.description,
      openBy: openBy ?? this.openBy,
      status: status ?? this.status,
      salesCode: salesCode ?? this.salesCode,
      orderId: orderId ?? this.orderId,
      seatQuantities: seatQuantities ?? this.seatQuantities,
      extensions: extensions ?? this.extensions,
      posOrder: posOrder ?? this.posOrder,
      billIndex: billIndex,
    );
  }

  @override
  String toString() {
    return 'TableEntity(id: $id, description: $description, openBy: $openBy, status: $status, salesCode: $salesCode, orderId: $orderId, seatQuantity: $seatQuantities, extension: $extensions, posOrder: $posOrder, billIndex: $billIndex)';
  }
}
