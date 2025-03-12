import 'package:xml/xml.dart';
import 'package:xml_annotation/xml_annotation.dart' as annotation;

part 'order_dto.g.dart';

@annotation.XmlRootElement()
@annotation.XmlSerializable()
class OrderDto {
  @annotation.XmlElement(name: 'POSNo')
  final int? posNo;

  @annotation.XmlElement(name: 'OrderNo')
  final int? orderNo;

  @annotation.XmlElement(name: 'ExtNo')
  final int? extNo;

  @annotation.XmlElement(name: 'Splited')
  final int? splited;

  @annotation.XmlElement(name: 'SeatNo')
  final int? seatNo;

  @annotation.XmlElement(name: 'SeqNo')
  final int? seqNo;

  @annotation.XmlElement(name: 'Modifier')
  final int? modifier;

  @annotation.XmlElement(name: 'RecNo')
  final int? recNo;

  @annotation.XmlElement(name: 'TrxVoidType')
  final int? trxVoidType;

  @annotation.XmlElement(name: 'BillNo')
  final int? billNo;

  @annotation.XmlElement(name: 'POSBizDate')
  final DateTime? posBizDate;

  @annotation.XmlElement(name: 'Status')
  final int? status;

  @annotation.XmlElement(name: 'SalesRepId')
  final String? salesRepId;

  @annotation.XmlElement(name: 'ItemType')
  final String? itemType;

  @annotation.XmlElement(name: 'ItemCode')
  final String? itemCode;

  @annotation.XmlElement(name: 'Qty')
  final int? qty;

  @annotation.XmlElement(name: 'Weight')
  final double? weight;

  @annotation.XmlElement(name: 'OrgPrice')
  final double? orgPrice;

  @annotation.XmlElement(name: 'DiscountAmt')
  final double? discountAmt;

  @annotation.XmlElement(name: 'TotAmt')
  final double? totAmt;

  @annotation.XmlElement(name: 'TimeConfirmed')
  final DateTime? timeConfirmed;

  @annotation.XmlElement(name: 'OrderRef')
  final String? orderRef;

  @annotation.XmlElement(name: 'RecptDesc')
  final String? recptDesc;

  @annotation.XmlElement(name: 'SalesCode')
  final String? salesCode;

  @annotation.XmlElement(name: 'SubCatg')
  final String? subCatg;

  @annotation.XmlElement(name: 'Brand')
  final String? brand;

  @annotation.XmlElement(name: 'UnitCost')
  final double? unitCost;

  @annotation.XmlElement(name: 'WeightItem')
  final String? weightItem;

  @annotation.XmlElement(name: 'EmpDiscount')
  final String? empDiscount;

  @annotation.XmlElement(name: 'Discountable')
  final String? discountable;

  @annotation.XmlElement(name: 'Preparation')
  final int? preparation;

  @annotation.XmlElement(name: 'ConcessCode')
  final String? concessCode;

  @annotation.XmlElement(name: 'Printer')
  final String? printer;

  @annotation.XmlElement(name: 'Size')
  final String? size;

  @annotation.XmlElement(name: 'Description')
  final String? description;

  @annotation.XmlElement(name: 'PromoClass')
  final int? promoClass;

  @annotation.XmlElement(name: 'PromoCode')
  final String? promoCode;

  @annotation.XmlElement(name: 'PromoQty')
  final int? promoQty;

  @annotation.XmlElement(name: 'PromoAmt')
  final double? promoAmt;

  @annotation.XmlElement(name: 'CatgCode')
  final String? catgCode;

  @annotation.XmlElement(name: 'PromoPrice')
  final double? promoPrice;

  @annotation.XmlElement(name: 'MinTrxAmt')
  final double? minTrxAmt;

  @annotation.XmlElement(name: 'MinQty')
  final int? minQty;

  @annotation.XmlElement(name: 'MaxQty')
  final int? maxQty;

  @annotation.XmlElement(name: 'PkgPrice')
  final double? pkgPrice;

  @annotation.XmlElement(name: 'PkgQty')
  final int? pkgQty;

  @annotation.XmlElement(name: 'PkgItems')
  final int? pkgItems;

  @annotation.XmlElement(name: 'Blanket')
  final String? blanket;

  @annotation.XmlElement(name: 'BlanketFld')
  final String? blanketFld;

  @annotation.XmlElement(name: 'TaxInd')
  final String? taxInd;

  @annotation.XmlElement(name: 'AuthId')
  final String? authId;

  @annotation.XmlElement(name: 'Reason')
  final String? reason;

  @annotation.XmlElement(name: 'Barcode')
  final String? barcode;

  @annotation.XmlElement(name: 'MasterCode')
  final String? masterCode;

  @annotation.XmlElement(name: 'Hidden')
  final String? hidden;

  @annotation.XmlElement(name: 'ComboClass')
  final String? comboClass;

  @annotation.XmlElement(name: 'Instruction')
  final String? instruction;

  @annotation.XmlElement(name: 'SalesRepName')
  final String? userOrder;

  @annotation.XmlElement(name: 'Tax')
  final int? tax;

  @annotation.XmlElement(name: 'TaxAmt')
  final double? taxAmt;

  OrderDto({
    this.posNo,
    this.orderNo,
    this.extNo,
    this.splited,
    this.seatNo,
    this.seqNo,
    this.modifier,
    this.recNo,
    this.trxVoidType,
    this.billNo,
    this.posBizDate,
    this.status,
    this.salesRepId,
    this.itemType,
    this.itemCode,
    this.qty,
    this.weight,
    this.orgPrice,
    this.discountAmt,
    this.totAmt,
    this.timeConfirmed,
    this.orderRef,
    this.recptDesc,
    this.salesCode,
    this.subCatg,
    this.brand,
    this.unitCost,
    this.weightItem,
    this.empDiscount,
    this.discountable,
    this.preparation,
    this.concessCode,
    this.printer,
    this.size,
    this.description,
    this.promoClass,
    this.promoCode,
    this.promoQty,
    this.promoAmt,
    this.catgCode,
    this.promoPrice,
    this.minTrxAmt,
    this.minQty,
    this.maxQty,
    this.pkgPrice,
    this.pkgQty,
    this.pkgItems,
    this.blanket,
    this.blanketFld,
    this.taxInd,
    this.authId,
    this.reason,
    this.barcode,
    this.masterCode,
    this.hidden,
    this.comboClass,
    this.instruction,
    this.userOrder,
    this.tax,
    this.taxAmt,
  });

  void buildXmlChildren(
    XmlBuilder builder, {
    Map<String, String> namespaces = const {},
  }) =>
      _$OrderDtoBuildXmlChildren(
        this,
        builder,
        namespaces: namespaces,
      );

  factory OrderDto.fromXmlElement(XmlElement element) =>
      _$OrderDtoFromXmlElement(element);

  void buildXmlElement(
    XmlBuilder builder, {
    Map<String, String> namespaces = const {},
  }) =>
      _$OrderDtoBuildXmlElement(
        this,
        builder,
        namespaces: namespaces,
      );

  List<XmlAttribute> toXmlAttributes({
    Map<String, String?> namespaces = const {},
  }) =>
      _$OrderDtoToXmlAttributes(
        this,
        namespaces: namespaces,
      );

  List<XmlNode> toXmlChildren({
    Map<String, String?> namespaces = const {},
  }) =>
      _$OrderDtoToXmlChildren(
        this,
        namespaces: namespaces,
      );

  XmlElement toXmlElement({
    Map<String, String?> namespaces = const {},
  }) =>
      _$OrderDtoToXmlElement(
        this,
        namespaces: namespaces,
      );

  @override
  String toString() {
    return 'OrderDto(posNo: $posNo, orderNo: $orderNo, extNo: $extNo, splited: $splited, seatNo: $seatNo, seqNo: $seqNo, modifier: $modifier, recNo: $recNo, trxVoidType: $trxVoidType, billNo: $billNo, posBizDate: $posBizDate, status: $status, salesRepId: $salesRepId, itemType: $itemType, itemCode: $itemCode, qty: $qty, weight: $weight, orgPrice: $orgPrice, discountAmt: $discountAmt, totAmt: $totAmt, timeConfirmed: $timeConfirmed, orderRef: $orderRef, recptDesc: $recptDesc, salesCode: $salesCode, subCatg: $subCatg, brand: $brand, unitCost: $unitCost, weightItem: $weightItem, empDiscount: $empDiscount, discountable: $discountable, preparation: $preparation, concessCode: $concessCode, printer: $printer, size: $size, description: $description, promoClass: $promoClass, promoCode: $promoCode, promoQty: $promoQty, promoAmt: $promoAmt, catgCode: $catgCode, promoPrice: $promoPrice, minTrxAmt: $minTrxAmt, minQty: $minQty, maxQty: $maxQty, pkgPrice: $pkgPrice, pkgQty: $pkgQty, pkgItems: $pkgItems, blanket: $blanket, blanketFld: $blanketFld, taxInd: $taxInd, authId: $authId, reason: $reason, barcode: $barcode, masterCode: $masterCode, hidden: $hidden, comboClass: $comboClass, instruction: $instruction, userOrder: $userOrder, tax: $tax, taxAmt: $taxAmt)';
  }
}
