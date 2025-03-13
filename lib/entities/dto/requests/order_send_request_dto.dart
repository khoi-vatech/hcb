class OrderSendRequestDto {
  final String dataTableString;
  final String sendNewOrder;
  final String reSendOrder;
  final String typeLoad;
  final String posNo;
  final String orderNo;
  final String extNo;
  final String splited;
  final String currTable;
  final String posBizDate;
  final String? currTableGroup;
  final String noOfPerson;
  final String salesCode;
  final String cashierId;
  final String cashierName;

  OrderSendRequestDto({
    required this.dataTableString,
    required this.sendNewOrder,
    required this.reSendOrder,
    required this.typeLoad,
    required this.posNo,
    required this.orderNo,
    required this.extNo,
    required this.splited,
    required this.currTable,
    required this.posBizDate,
    this.currTableGroup,
    required this.noOfPerson,
    required this.salesCode,
    required this.cashierId,
    required this.cashierName,
  });

  @override
  String toString() {
    return 'OrderSendRequestDto(dataTableString: $dataTableString, sendNewOrder: $sendNewOrder, reSendOrder: $reSendOrder, typeLoad: $typeLoad, posNo: $posNo, orderNo: $orderNo, extNo: $extNo, splited: $splited, currTable: $currTable, posBizDate: $posBizDate, currTableGroup: $currTableGroup, noOfPerson: $noOfPerson, salesCode: $salesCode, cashierId: $cashierId, cashierName: $cashierName)';
  }
}
