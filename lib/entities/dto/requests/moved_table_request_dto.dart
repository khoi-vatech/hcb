class MovedTableRequestDto {
  final String? currTable;
  final String? moveTable;
  final String? currTableGroup;
  final String? posNo;
  final String? orderNo;
  final String? extNo;
  final String? splited;
  final String? cashierId;

  const MovedTableRequestDto({
    this.currTable,
    this.moveTable,
    this.currTableGroup,
    this.posNo,
    this.orderNo,
    this.extNo,
    this.splited,
    this.cashierId,
  });

  @override
  String toString() {
    return 'MovedTableRequestDto(currTable: $currTable, moveTable: $moveTable, currTableGroup: $currTableGroup, posNo: $posNo, orderNo: $orderNo, extNo: $extNo, splited: $splited, cashierId: $cashierId)';
  }
}
