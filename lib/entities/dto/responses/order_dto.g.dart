// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_dto.dart';

// **************************************************************************
// XmlSerializableGenerator
// **************************************************************************

void _$OrderDtoBuildXmlChildren(OrderDto instance, XmlBuilder builder,
    {Map<String, String> namespaces = const {}}) {
  final posNo = instance.posNo;
  final posNoSerialized = posNo?.toString();
  builder.element('POSNo', nest: () {
    if (posNoSerialized != null) {
      builder.text(posNoSerialized);
    }
  });
  final orderNo = instance.orderNo;
  final orderNoSerialized = orderNo?.toString();
  builder.element('OrderNo', nest: () {
    if (orderNoSerialized != null) {
      builder.text(orderNoSerialized);
    }
  });
  final extNo = instance.extNo;
  final extNoSerialized = extNo?.toString();
  builder.element('ExtNo', nest: () {
    if (extNoSerialized != null) {
      builder.text(extNoSerialized);
    }
  });
  final splited = instance.splited;
  final splitedSerialized = splited?.toString();
  builder.element('Splited', nest: () {
    if (splitedSerialized != null) {
      builder.text(splitedSerialized);
    }
  });
  final seatNo = instance.seatNo;
  final seatNoSerialized = seatNo?.toString();
  builder.element('SeatNo', nest: () {
    if (seatNoSerialized != null) {
      builder.text(seatNoSerialized);
    }
  });
  final seqNo = instance.seqNo;
  final seqNoSerialized = seqNo?.toString();
  builder.element('SeqNo', nest: () {
    if (seqNoSerialized != null) {
      builder.text(seqNoSerialized);
    }
  });
  final modifier = instance.modifier;
  final modifierSerialized = modifier?.toString();
  builder.element('Modifier', nest: () {
    if (modifierSerialized != null) {
      builder.text(modifierSerialized);
    }
  });
  final recNo = instance.recNo;
  final recNoSerialized = recNo?.toString();
  builder.element('RecNo', nest: () {
    if (recNoSerialized != null) {
      builder.text(recNoSerialized);
    }
  });
  final trxVoidType = instance.trxVoidType;
  final trxVoidTypeSerialized = trxVoidType?.toString();
  builder.element('TrxVoidType', nest: () {
    if (trxVoidTypeSerialized != null) {
      builder.text(trxVoidTypeSerialized);
    }
  });
  final billNo = instance.billNo;
  final billNoSerialized = billNo?.toString();
  builder.element('BillNo', nest: () {
    if (billNoSerialized != null) {
      builder.text(billNoSerialized);
    }
  });
  final posBizDate = instance.posBizDate;
  final posBizDateSerialized = posBizDate?.toIso8601String();
  builder.element('POSBizDate', nest: () {
    if (posBizDateSerialized != null) {
      builder.text(posBizDateSerialized);
    }
  });
  final status = instance.status;
  final statusSerialized = status?.toString();
  builder.element('Status', nest: () {
    if (statusSerialized != null) {
      builder.text(statusSerialized);
    }
  });
  final salesRepId = instance.salesRepId;
  final salesRepIdSerialized = salesRepId;
  builder.element('SalesRepId', nest: () {
    if (salesRepIdSerialized != null) {
      builder.text(salesRepIdSerialized);
    }
  });
  final itemType = instance.itemType;
  final itemTypeSerialized = itemType;
  builder.element('ItemType', nest: () {
    if (itemTypeSerialized != null) {
      builder.text(itemTypeSerialized);
    }
  });
  final itemCode = instance.itemCode;
  final itemCodeSerialized = itemCode;
  builder.element('ItemCode', nest: () {
    if (itemCodeSerialized != null) {
      builder.text(itemCodeSerialized);
    }
  });
  final qty = instance.qty;
  final qtySerialized = qty?.toString();
  builder.element('Qty', nest: () {
    if (qtySerialized != null) {
      builder.text(qtySerialized);
    }
  });
  final weight = instance.weight;
  final weightSerialized = weight?.toString();
  builder.element('Weight', nest: () {
    if (weightSerialized != null) {
      builder.text(weightSerialized);
    }
  });
  final orgPrice = instance.orgPrice;
  final orgPriceSerialized = orgPrice?.toString();
  builder.element('OrgPrice', nest: () {
    if (orgPriceSerialized != null) {
      builder.text(orgPriceSerialized);
    }
  });
  final discountAmt = instance.discountAmt;
  final discountAmtSerialized = discountAmt?.toString();
  builder.element('DiscountAmt', nest: () {
    if (discountAmtSerialized != null) {
      builder.text(discountAmtSerialized);
    }
  });
  final totAmt = instance.totAmt;
  final totAmtSerialized = totAmt?.toString();
  builder.element('TotAmt', nest: () {
    if (totAmtSerialized != null) {
      builder.text(totAmtSerialized);
    }
  });
  final timeConfirmed = instance.timeConfirmed;
  final timeConfirmedSerialized = timeConfirmed?.toIso8601String();
  builder.element('TimeConfirmed', nest: () {
    if (timeConfirmedSerialized != null) {
      builder.text(timeConfirmedSerialized);
    }
  });
  final orderRef = instance.orderRef;
  final orderRefSerialized = orderRef;
  builder.element('OrderRef', nest: () {
    if (orderRefSerialized != null) {
      builder.text(orderRefSerialized);
    }
  });
  final recptDesc = instance.recptDesc;
  final recptDescSerialized = recptDesc;
  builder.element('RecptDesc', nest: () {
    if (recptDescSerialized != null) {
      builder.text(recptDescSerialized);
    }
  });
  final salesCode = instance.salesCode;
  final salesCodeSerialized = salesCode;
  builder.element('SalesCode', nest: () {
    if (salesCodeSerialized != null) {
      builder.text(salesCodeSerialized);
    }
  });
  final subCatg = instance.subCatg;
  final subCatgSerialized = subCatg;
  builder.element('SubCatg', nest: () {
    if (subCatgSerialized != null) {
      builder.text(subCatgSerialized);
    }
  });
  final brand = instance.brand;
  final brandSerialized = brand;
  builder.element('Brand', nest: () {
    if (brandSerialized != null) {
      builder.text(brandSerialized);
    }
  });
  final unitCost = instance.unitCost;
  final unitCostSerialized = unitCost?.toString();
  builder.element('UnitCost', nest: () {
    if (unitCostSerialized != null) {
      builder.text(unitCostSerialized);
    }
  });
  final weightItem = instance.weightItem;
  final weightItemSerialized = weightItem;
  builder.element('WeightItem', nest: () {
    if (weightItemSerialized != null) {
      builder.text(weightItemSerialized);
    }
  });
  final empDiscount = instance.empDiscount;
  final empDiscountSerialized = empDiscount;
  builder.element('EmpDiscount', nest: () {
    if (empDiscountSerialized != null) {
      builder.text(empDiscountSerialized);
    }
  });
  final discountable = instance.discountable;
  final discountableSerialized = discountable;
  builder.element('Discountable', nest: () {
    if (discountableSerialized != null) {
      builder.text(discountableSerialized);
    }
  });
  final preparation = instance.preparation;
  final preparationSerialized = preparation?.toString();
  builder.element('Preparation', nest: () {
    if (preparationSerialized != null) {
      builder.text(preparationSerialized);
    }
  });
  final concessCode = instance.concessCode;
  final concessCodeSerialized = concessCode;
  builder.element('ConcessCode', nest: () {
    if (concessCodeSerialized != null) {
      builder.text(concessCodeSerialized);
    }
  });
  final printer = instance.printer;
  final printerSerialized = printer;
  builder.element('Printer', nest: () {
    if (printerSerialized != null) {
      builder.text(printerSerialized);
    }
  });
  final size = instance.size;
  final sizeSerialized = size;
  builder.element('Size', nest: () {
    if (sizeSerialized != null) {
      builder.text(sizeSerialized);
    }
  });
  final description = instance.description;
  final descriptionSerialized = description;
  builder.element('Description', nest: () {
    if (descriptionSerialized != null) {
      builder.text(descriptionSerialized);
    }
  });
  final promoClass = instance.promoClass;
  final promoClassSerialized = promoClass?.toString();
  builder.element('PromoClass', nest: () {
    if (promoClassSerialized != null) {
      builder.text(promoClassSerialized);
    }
  });
  final promoCode = instance.promoCode;
  final promoCodeSerialized = promoCode;
  builder.element('PromoCode', nest: () {
    if (promoCodeSerialized != null) {
      builder.text(promoCodeSerialized);
    }
  });
  final promoQty = instance.promoQty;
  final promoQtySerialized = promoQty?.toString();
  builder.element('PromoQty', nest: () {
    if (promoQtySerialized != null) {
      builder.text(promoQtySerialized);
    }
  });
  final promoAmt = instance.promoAmt;
  final promoAmtSerialized = promoAmt?.toString();
  builder.element('PromoAmt', nest: () {
    if (promoAmtSerialized != null) {
      builder.text(promoAmtSerialized);
    }
  });
  final catgCode = instance.catgCode;
  final catgCodeSerialized = catgCode;
  builder.element('CatgCode', nest: () {
    if (catgCodeSerialized != null) {
      builder.text(catgCodeSerialized);
    }
  });
  final promoPrice = instance.promoPrice;
  final promoPriceSerialized = promoPrice?.toString();
  builder.element('PromoPrice', nest: () {
    if (promoPriceSerialized != null) {
      builder.text(promoPriceSerialized);
    }
  });
  final minTrxAmt = instance.minTrxAmt;
  final minTrxAmtSerialized = minTrxAmt?.toString();
  builder.element('MinTrxAmt', nest: () {
    if (minTrxAmtSerialized != null) {
      builder.text(minTrxAmtSerialized);
    }
  });
  final minQty = instance.minQty;
  final minQtySerialized = minQty?.toString();
  builder.element('MinQty', nest: () {
    if (minQtySerialized != null) {
      builder.text(minQtySerialized);
    }
  });
  final maxQty = instance.maxQty;
  final maxQtySerialized = maxQty?.toString();
  builder.element('MaxQty', nest: () {
    if (maxQtySerialized != null) {
      builder.text(maxQtySerialized);
    }
  });
  final pkgPrice = instance.pkgPrice;
  final pkgPriceSerialized = pkgPrice?.toString();
  builder.element('PkgPrice', nest: () {
    if (pkgPriceSerialized != null) {
      builder.text(pkgPriceSerialized);
    }
  });
  final pkgQty = instance.pkgQty;
  final pkgQtySerialized = pkgQty?.toString();
  builder.element('PkgQty', nest: () {
    if (pkgQtySerialized != null) {
      builder.text(pkgQtySerialized);
    }
  });
  final pkgItems = instance.pkgItems;
  final pkgItemsSerialized = pkgItems?.toString();
  builder.element('PkgItems', nest: () {
    if (pkgItemsSerialized != null) {
      builder.text(pkgItemsSerialized);
    }
  });
  final blanket = instance.blanket;
  final blanketSerialized = blanket;
  builder.element('Blanket', nest: () {
    if (blanketSerialized != null) {
      builder.text(blanketSerialized);
    }
  });
  final blanketFld = instance.blanketFld;
  final blanketFldSerialized = blanketFld;
  builder.element('BlanketFld', nest: () {
    if (blanketFldSerialized != null) {
      builder.text(blanketFldSerialized);
    }
  });
  final taxInd = instance.taxInd;
  final taxIndSerialized = taxInd;
  builder.element('TaxInd', nest: () {
    if (taxIndSerialized != null) {
      builder.text(taxIndSerialized);
    }
  });
  final authId = instance.authId;
  final authIdSerialized = authId;
  builder.element('AuthId', nest: () {
    if (authIdSerialized != null) {
      builder.text(authIdSerialized);
    }
  });
  final reason = instance.reason;
  final reasonSerialized = reason;
  builder.element('Reason', nest: () {
    if (reasonSerialized != null) {
      builder.text(reasonSerialized);
    }
  });
  final barcode = instance.barcode;
  final barcodeSerialized = barcode;
  builder.element('Barcode', nest: () {
    if (barcodeSerialized != null) {
      builder.text(barcodeSerialized);
    }
  });
  final masterCode = instance.masterCode;
  final masterCodeSerialized = masterCode;
  builder.element('MasterCode', nest: () {
    if (masterCodeSerialized != null) {
      builder.text(masterCodeSerialized);
    }
  });
  final hidden = instance.hidden;
  final hiddenSerialized = hidden;
  builder.element('Hidden', nest: () {
    if (hiddenSerialized != null) {
      builder.text(hiddenSerialized);
    }
  });
  final comboClass = instance.comboClass;
  final comboClassSerialized = comboClass;
  builder.element('ComboClass', nest: () {
    if (comboClassSerialized != null) {
      builder.text(comboClassSerialized);
    }
  });
  final instruction = instance.instruction;
  final instructionSerialized = instruction;
  builder.element('Instruction', nest: () {
    if (instructionSerialized != null) {
      builder.text(instructionSerialized);
    }
  });
  final userOrder = instance.userOrder;
  final userOrderSerialized = userOrder;
  builder.element('SalesRepName', nest: () {
    if (userOrderSerialized != null) {
      builder.text(userOrderSerialized);
    }
  });
  final tax = instance.tax;
  final taxSerialized = tax?.toString();
  builder.element('Tax', nest: () {
    if (taxSerialized != null) {
      builder.text(taxSerialized);
    }
  });
  final taxAmt = instance.taxAmt;
  final taxAmtSerialized = taxAmt?.toString();
  builder.element('TaxAmt', nest: () {
    if (taxAmtSerialized != null) {
      builder.text(taxAmtSerialized);
    }
  });
}

void _$OrderDtoBuildXmlElement(OrderDto instance, XmlBuilder builder,
    {Map<String, String> namespaces = const {}}) {
  builder.element('OrderDto', namespaces: namespaces, nest: () {
    instance.buildXmlChildren(builder, namespaces: namespaces);
  });
}

OrderDto _$OrderDtoFromXmlElement(XmlElement element) {
  final posNo = element.getElement('POSNo')?.getText();
  final orderNo = element.getElement('OrderNo')?.getText();
  final extNo = element.getElement('ExtNo')?.getText();
  final splited = element.getElement('Splited')?.getText();
  final seatNo = element.getElement('SeatNo')?.getText();
  final seqNo = element.getElement('SeqNo')?.getText();
  final modifier = element.getElement('Modifier')?.getText();
  final recNo = element.getElement('RecNo')?.getText();
  final trxVoidType = element.getElement('TrxVoidType')?.getText();
  final billNo = element.getElement('BillNo')?.getText();
  final posBizDate = element.getElement('POSBizDate')?.getText();
  final status = element.getElement('Status')?.getText();
  final salesRepId = element.getElement('SalesRepId')?.getText();
  final itemType = element.getElement('ItemType')?.getText();
  final itemCode = element.getElement('ItemCode')?.getText();
  final qty = element.getElement('Qty')?.getText();
  final weight = element.getElement('Weight')?.getText();
  final orgPrice = element.getElement('OrgPrice')?.getText();
  final discountAmt = element.getElement('DiscountAmt')?.getText();
  final totAmt = element.getElement('TotAmt')?.getText();
  final timeConfirmed = element.getElement('TimeConfirmed')?.getText();
  final orderRef = element.getElement('OrderRef')?.getText();
  final recptDesc = element.getElement('RecptDesc')?.getText();
  final salesCode = element.getElement('SalesCode')?.getText();
  final subCatg = element.getElement('SubCatg')?.getText();
  final brand = element.getElement('Brand')?.getText();
  final unitCost = element.getElement('UnitCost')?.getText();
  final weightItem = element.getElement('WeightItem')?.getText();
  final empDiscount = element.getElement('EmpDiscount')?.getText();
  final discountable = element.getElement('Discountable')?.getText();
  final preparation = element.getElement('Preparation')?.getText();
  final concessCode = element.getElement('ConcessCode')?.getText();
  final printer = element.getElement('Printer')?.getText();
  final size = element.getElement('Size')?.getText();
  final description = element.getElement('Description')?.getText();
  final promoClass = element.getElement('PromoClass')?.getText();
  final promoCode = element.getElement('PromoCode')?.getText();
  final promoQty = element.getElement('PromoQty')?.getText();
  final promoAmt = element.getElement('PromoAmt')?.getText();
  final catgCode = element.getElement('CatgCode')?.getText();
  final promoPrice = element.getElement('PromoPrice')?.getText();
  final minTrxAmt = element.getElement('MinTrxAmt')?.getText();
  final minQty = element.getElement('MinQty')?.getText();
  final maxQty = element.getElement('MaxQty')?.getText();
  final pkgPrice = element.getElement('PkgPrice')?.getText();
  final pkgQty = element.getElement('PkgQty')?.getText();
  final pkgItems = element.getElement('PkgItems')?.getText();
  final blanket = element.getElement('Blanket')?.getText();
  final blanketFld = element.getElement('BlanketFld')?.getText();
  final taxInd = element.getElement('TaxInd')?.getText();
  final authId = element.getElement('AuthId')?.getText();
  final reason = element.getElement('Reason')?.getText();
  final barcode = element.getElement('Barcode')?.getText();
  final masterCode = element.getElement('MasterCode')?.getText();
  final hidden = element.getElement('Hidden')?.getText();
  final comboClass = element.getElement('ComboClass')?.getText();
  final instruction = element.getElement('Instruction')?.getText();
  final userOrder = element.getElement('SalesRepName')?.getText();
  final tax = element.getElement('Tax')?.getText();
  final taxAmt = element.getElement('TaxAmt')?.getText();
  return OrderDto(
      posNo: posNo != null ? int.parse(posNo) : null,
      orderNo: orderNo != null ? int.parse(orderNo) : null,
      extNo: extNo != null ? int.parse(extNo) : null,
      splited: splited != null ? int.parse(splited) : null,
      seatNo: seatNo != null ? int.parse(seatNo) : null,
      seqNo: seqNo != null ? int.parse(seqNo) : null,
      modifier: modifier != null ? int.parse(modifier) : null,
      recNo: recNo != null ? int.parse(recNo) : null,
      trxVoidType: trxVoidType != null ? int.parse(trxVoidType) : null,
      billNo: billNo != null ? int.parse(billNo) : null,
      posBizDate: posBizDate != null ? DateTime.parse(posBizDate) : null,
      status: status != null ? int.parse(status) : null,
      salesRepId: salesRepId,
      itemType: itemType,
      itemCode: itemCode,
      qty: qty != null ? int.parse(qty) : null,
      weight: weight != null ? double.parse(weight) : null,
      orgPrice: orgPrice != null ? double.parse(orgPrice) : null,
      discountAmt: discountAmt != null ? double.parse(discountAmt) : null,
      totAmt: totAmt != null ? double.parse(totAmt) : null,
      timeConfirmed:
          timeConfirmed != null ? DateTime.parse(timeConfirmed) : null,
      orderRef: orderRef,
      recptDesc: recptDesc,
      salesCode: salesCode,
      subCatg: subCatg,
      brand: brand,
      unitCost: unitCost != null ? double.parse(unitCost) : null,
      weightItem: weightItem,
      empDiscount: empDiscount,
      discountable: discountable,
      preparation: preparation != null ? int.parse(preparation) : null,
      concessCode: concessCode,
      printer: printer,
      size: size,
      description: description,
      promoClass: promoClass != null ? int.parse(promoClass) : null,
      promoCode: promoCode,
      promoQty: promoQty != null ? int.parse(promoQty) : null,
      promoAmt: promoAmt != null ? double.parse(promoAmt) : null,
      catgCode: catgCode,
      promoPrice: promoPrice != null ? double.parse(promoPrice) : null,
      minTrxAmt: minTrxAmt != null ? double.parse(minTrxAmt) : null,
      minQty: minQty != null ? int.parse(minQty) : null,
      maxQty: maxQty != null ? int.parse(maxQty) : null,
      pkgPrice: pkgPrice != null ? double.parse(pkgPrice) : null,
      pkgQty: pkgQty != null ? int.parse(pkgQty) : null,
      pkgItems: pkgItems != null ? int.parse(pkgItems) : null,
      blanket: blanket,
      blanketFld: blanketFld,
      taxInd: taxInd,
      authId: authId,
      reason: reason,
      barcode: barcode,
      masterCode: masterCode,
      hidden: hidden,
      comboClass: comboClass,
      instruction: instruction,
      userOrder: userOrder,
      tax: tax != null ? int.parse(tax) : null,
      taxAmt: taxAmt != null ? double.parse(taxAmt) : null);
}

List<XmlAttribute> _$OrderDtoToXmlAttributes(OrderDto instance,
    {Map<String, String?> namespaces = const {}}) {
  final attributes = <XmlAttribute>[];
  return attributes;
}

List<XmlNode> _$OrderDtoToXmlChildren(OrderDto instance,
    {Map<String, String?> namespaces = const {}}) {
  final children = <XmlNode>[];
  final posNo = instance.posNo;
  final posNoSerialized = posNo?.toString();
  final posNoConstructed = XmlElement(XmlName('POSNo'), [],
      posNoSerialized != null ? [XmlText(posNoSerialized)] : []);
  children.add(posNoConstructed);
  final orderNo = instance.orderNo;
  final orderNoSerialized = orderNo?.toString();
  final orderNoConstructed = XmlElement(XmlName('OrderNo'), [],
      orderNoSerialized != null ? [XmlText(orderNoSerialized)] : []);
  children.add(orderNoConstructed);
  final extNo = instance.extNo;
  final extNoSerialized = extNo?.toString();
  final extNoConstructed = XmlElement(XmlName('ExtNo'), [],
      extNoSerialized != null ? [XmlText(extNoSerialized)] : []);
  children.add(extNoConstructed);
  final splited = instance.splited;
  final splitedSerialized = splited?.toString();
  final splitedConstructed = XmlElement(XmlName('Splited'), [],
      splitedSerialized != null ? [XmlText(splitedSerialized)] : []);
  children.add(splitedConstructed);
  final seatNo = instance.seatNo;
  final seatNoSerialized = seatNo?.toString();
  final seatNoConstructed = XmlElement(XmlName('SeatNo'), [],
      seatNoSerialized != null ? [XmlText(seatNoSerialized)] : []);
  children.add(seatNoConstructed);
  final seqNo = instance.seqNo;
  final seqNoSerialized = seqNo?.toString();
  final seqNoConstructed = XmlElement(XmlName('SeqNo'), [],
      seqNoSerialized != null ? [XmlText(seqNoSerialized)] : []);
  children.add(seqNoConstructed);
  final modifier = instance.modifier;
  final modifierSerialized = modifier?.toString();
  final modifierConstructed = XmlElement(XmlName('Modifier'), [],
      modifierSerialized != null ? [XmlText(modifierSerialized)] : []);
  children.add(modifierConstructed);
  final recNo = instance.recNo;
  final recNoSerialized = recNo?.toString();
  final recNoConstructed = XmlElement(XmlName('RecNo'), [],
      recNoSerialized != null ? [XmlText(recNoSerialized)] : []);
  children.add(recNoConstructed);
  final trxVoidType = instance.trxVoidType;
  final trxVoidTypeSerialized = trxVoidType?.toString();
  final trxVoidTypeConstructed = XmlElement(XmlName('TrxVoidType'), [],
      trxVoidTypeSerialized != null ? [XmlText(trxVoidTypeSerialized)] : []);
  children.add(trxVoidTypeConstructed);
  final billNo = instance.billNo;
  final billNoSerialized = billNo?.toString();
  final billNoConstructed = XmlElement(XmlName('BillNo'), [],
      billNoSerialized != null ? [XmlText(billNoSerialized)] : []);
  children.add(billNoConstructed);
  final posBizDate = instance.posBizDate;
  final posBizDateSerialized = posBizDate?.toIso8601String();
  final posBizDateConstructed = XmlElement(XmlName('POSBizDate'), [],
      posBizDateSerialized != null ? [XmlText(posBizDateSerialized)] : []);
  children.add(posBizDateConstructed);
  final status = instance.status;
  final statusSerialized = status?.toString();
  final statusConstructed = XmlElement(XmlName('Status'), [],
      statusSerialized != null ? [XmlText(statusSerialized)] : []);
  children.add(statusConstructed);
  final salesRepId = instance.salesRepId;
  final salesRepIdSerialized = salesRepId;
  final salesRepIdConstructed = XmlElement(XmlName('SalesRepId'), [],
      salesRepIdSerialized != null ? [XmlText(salesRepIdSerialized)] : []);
  children.add(salesRepIdConstructed);
  final itemType = instance.itemType;
  final itemTypeSerialized = itemType;
  final itemTypeConstructed = XmlElement(XmlName('ItemType'), [],
      itemTypeSerialized != null ? [XmlText(itemTypeSerialized)] : []);
  children.add(itemTypeConstructed);
  final itemCode = instance.itemCode;
  final itemCodeSerialized = itemCode;
  final itemCodeConstructed = XmlElement(XmlName('ItemCode'), [],
      itemCodeSerialized != null ? [XmlText(itemCodeSerialized)] : []);
  children.add(itemCodeConstructed);
  final qty = instance.qty;
  final qtySerialized = qty?.toString();
  final qtyConstructed = XmlElement(XmlName('Qty'), [],
      qtySerialized != null ? [XmlText(qtySerialized)] : []);
  children.add(qtyConstructed);
  final weight = instance.weight;
  final weightSerialized = weight?.toString();
  final weightConstructed = XmlElement(XmlName('Weight'), [],
      weightSerialized != null ? [XmlText(weightSerialized)] : []);
  children.add(weightConstructed);
  final orgPrice = instance.orgPrice;
  final orgPriceSerialized = orgPrice?.toString();
  final orgPriceConstructed = XmlElement(XmlName('OrgPrice'), [],
      orgPriceSerialized != null ? [XmlText(orgPriceSerialized)] : []);
  children.add(orgPriceConstructed);
  final discountAmt = instance.discountAmt;
  final discountAmtSerialized = discountAmt?.toString();
  final discountAmtConstructed = XmlElement(XmlName('DiscountAmt'), [],
      discountAmtSerialized != null ? [XmlText(discountAmtSerialized)] : []);
  children.add(discountAmtConstructed);
  final totAmt = instance.totAmt;
  final totAmtSerialized = totAmt?.toString();
  final totAmtConstructed = XmlElement(XmlName('TotAmt'), [],
      totAmtSerialized != null ? [XmlText(totAmtSerialized)] : []);
  children.add(totAmtConstructed);
  final timeConfirmed = instance.timeConfirmed;
  final timeConfirmedSerialized = timeConfirmed?.toIso8601String();
  final timeConfirmedConstructed = XmlElement(
      XmlName('TimeConfirmed'),
      [],
      timeConfirmedSerialized != null
          ? [XmlText(timeConfirmedSerialized)]
          : []);
  children.add(timeConfirmedConstructed);
  final orderRef = instance.orderRef;
  final orderRefSerialized = orderRef;
  final orderRefConstructed = XmlElement(XmlName('OrderRef'), [],
      orderRefSerialized != null ? [XmlText(orderRefSerialized)] : []);
  children.add(orderRefConstructed);
  final recptDesc = instance.recptDesc;
  final recptDescSerialized = recptDesc;
  final recptDescConstructed = XmlElement(XmlName('RecptDesc'), [],
      recptDescSerialized != null ? [XmlText(recptDescSerialized)] : []);
  children.add(recptDescConstructed);
  final salesCode = instance.salesCode;
  final salesCodeSerialized = salesCode;
  final salesCodeConstructed = XmlElement(XmlName('SalesCode'), [],
      salesCodeSerialized != null ? [XmlText(salesCodeSerialized)] : []);
  children.add(salesCodeConstructed);
  final subCatg = instance.subCatg;
  final subCatgSerialized = subCatg;
  final subCatgConstructed = XmlElement(XmlName('SubCatg'), [],
      subCatgSerialized != null ? [XmlText(subCatgSerialized)] : []);
  children.add(subCatgConstructed);
  final brand = instance.brand;
  final brandSerialized = brand;
  final brandConstructed = XmlElement(XmlName('Brand'), [],
      brandSerialized != null ? [XmlText(brandSerialized)] : []);
  children.add(brandConstructed);
  final unitCost = instance.unitCost;
  final unitCostSerialized = unitCost?.toString();
  final unitCostConstructed = XmlElement(XmlName('UnitCost'), [],
      unitCostSerialized != null ? [XmlText(unitCostSerialized)] : []);
  children.add(unitCostConstructed);
  final weightItem = instance.weightItem;
  final weightItemSerialized = weightItem;
  final weightItemConstructed = XmlElement(XmlName('WeightItem'), [],
      weightItemSerialized != null ? [XmlText(weightItemSerialized)] : []);
  children.add(weightItemConstructed);
  final empDiscount = instance.empDiscount;
  final empDiscountSerialized = empDiscount;
  final empDiscountConstructed = XmlElement(XmlName('EmpDiscount'), [],
      empDiscountSerialized != null ? [XmlText(empDiscountSerialized)] : []);
  children.add(empDiscountConstructed);
  final discountable = instance.discountable;
  final discountableSerialized = discountable;
  final discountableConstructed = XmlElement(XmlName('Discountable'), [],
      discountableSerialized != null ? [XmlText(discountableSerialized)] : []);
  children.add(discountableConstructed);
  final preparation = instance.preparation;
  final preparationSerialized = preparation?.toString();
  final preparationConstructed = XmlElement(XmlName('Preparation'), [],
      preparationSerialized != null ? [XmlText(preparationSerialized)] : []);
  children.add(preparationConstructed);
  final concessCode = instance.concessCode;
  final concessCodeSerialized = concessCode;
  final concessCodeConstructed = XmlElement(XmlName('ConcessCode'), [],
      concessCodeSerialized != null ? [XmlText(concessCodeSerialized)] : []);
  children.add(concessCodeConstructed);
  final printer = instance.printer;
  final printerSerialized = printer;
  final printerConstructed = XmlElement(XmlName('Printer'), [],
      printerSerialized != null ? [XmlText(printerSerialized)] : []);
  children.add(printerConstructed);
  final size = instance.size;
  final sizeSerialized = size;
  final sizeConstructed = XmlElement(XmlName('Size'), [],
      sizeSerialized != null ? [XmlText(sizeSerialized)] : []);
  children.add(sizeConstructed);
  final description = instance.description;
  final descriptionSerialized = description;
  final descriptionConstructed = XmlElement(XmlName('Description'), [],
      descriptionSerialized != null ? [XmlText(descriptionSerialized)] : []);
  children.add(descriptionConstructed);
  final promoClass = instance.promoClass;
  final promoClassSerialized = promoClass?.toString();
  final promoClassConstructed = XmlElement(XmlName('PromoClass'), [],
      promoClassSerialized != null ? [XmlText(promoClassSerialized)] : []);
  children.add(promoClassConstructed);
  final promoCode = instance.promoCode;
  final promoCodeSerialized = promoCode;
  final promoCodeConstructed = XmlElement(XmlName('PromoCode'), [],
      promoCodeSerialized != null ? [XmlText(promoCodeSerialized)] : []);
  children.add(promoCodeConstructed);
  final promoQty = instance.promoQty;
  final promoQtySerialized = promoQty?.toString();
  final promoQtyConstructed = XmlElement(XmlName('PromoQty'), [],
      promoQtySerialized != null ? [XmlText(promoQtySerialized)] : []);
  children.add(promoQtyConstructed);
  final promoAmt = instance.promoAmt;
  final promoAmtSerialized = promoAmt?.toString();
  final promoAmtConstructed = XmlElement(XmlName('PromoAmt'), [],
      promoAmtSerialized != null ? [XmlText(promoAmtSerialized)] : []);
  children.add(promoAmtConstructed);
  final catgCode = instance.catgCode;
  final catgCodeSerialized = catgCode;
  final catgCodeConstructed = XmlElement(XmlName('CatgCode'), [],
      catgCodeSerialized != null ? [XmlText(catgCodeSerialized)] : []);
  children.add(catgCodeConstructed);
  final promoPrice = instance.promoPrice;
  final promoPriceSerialized = promoPrice?.toString();
  final promoPriceConstructed = XmlElement(XmlName('PromoPrice'), [],
      promoPriceSerialized != null ? [XmlText(promoPriceSerialized)] : []);
  children.add(promoPriceConstructed);
  final minTrxAmt = instance.minTrxAmt;
  final minTrxAmtSerialized = minTrxAmt?.toString();
  final minTrxAmtConstructed = XmlElement(XmlName('MinTrxAmt'), [],
      minTrxAmtSerialized != null ? [XmlText(minTrxAmtSerialized)] : []);
  children.add(minTrxAmtConstructed);
  final minQty = instance.minQty;
  final minQtySerialized = minQty?.toString();
  final minQtyConstructed = XmlElement(XmlName('MinQty'), [],
      minQtySerialized != null ? [XmlText(minQtySerialized)] : []);
  children.add(minQtyConstructed);
  final maxQty = instance.maxQty;
  final maxQtySerialized = maxQty?.toString();
  final maxQtyConstructed = XmlElement(XmlName('MaxQty'), [],
      maxQtySerialized != null ? [XmlText(maxQtySerialized)] : []);
  children.add(maxQtyConstructed);
  final pkgPrice = instance.pkgPrice;
  final pkgPriceSerialized = pkgPrice?.toString();
  final pkgPriceConstructed = XmlElement(XmlName('PkgPrice'), [],
      pkgPriceSerialized != null ? [XmlText(pkgPriceSerialized)] : []);
  children.add(pkgPriceConstructed);
  final pkgQty = instance.pkgQty;
  final pkgQtySerialized = pkgQty?.toString();
  final pkgQtyConstructed = XmlElement(XmlName('PkgQty'), [],
      pkgQtySerialized != null ? [XmlText(pkgQtySerialized)] : []);
  children.add(pkgQtyConstructed);
  final pkgItems = instance.pkgItems;
  final pkgItemsSerialized = pkgItems?.toString();
  final pkgItemsConstructed = XmlElement(XmlName('PkgItems'), [],
      pkgItemsSerialized != null ? [XmlText(pkgItemsSerialized)] : []);
  children.add(pkgItemsConstructed);
  final blanket = instance.blanket;
  final blanketSerialized = blanket;
  final blanketConstructed = XmlElement(XmlName('Blanket'), [],
      blanketSerialized != null ? [XmlText(blanketSerialized)] : []);
  children.add(blanketConstructed);
  final blanketFld = instance.blanketFld;
  final blanketFldSerialized = blanketFld;
  final blanketFldConstructed = XmlElement(XmlName('BlanketFld'), [],
      blanketFldSerialized != null ? [XmlText(blanketFldSerialized)] : []);
  children.add(blanketFldConstructed);
  final taxInd = instance.taxInd;
  final taxIndSerialized = taxInd;
  final taxIndConstructed = XmlElement(XmlName('TaxInd'), [],
      taxIndSerialized != null ? [XmlText(taxIndSerialized)] : []);
  children.add(taxIndConstructed);
  final authId = instance.authId;
  final authIdSerialized = authId;
  final authIdConstructed = XmlElement(XmlName('AuthId'), [],
      authIdSerialized != null ? [XmlText(authIdSerialized)] : []);
  children.add(authIdConstructed);
  final reason = instance.reason;
  final reasonSerialized = reason;
  final reasonConstructed = XmlElement(XmlName('Reason'), [],
      reasonSerialized != null ? [XmlText(reasonSerialized)] : []);
  children.add(reasonConstructed);
  final barcode = instance.barcode;
  final barcodeSerialized = barcode;
  final barcodeConstructed = XmlElement(XmlName('Barcode'), [],
      barcodeSerialized != null ? [XmlText(barcodeSerialized)] : []);
  children.add(barcodeConstructed);
  final masterCode = instance.masterCode;
  final masterCodeSerialized = masterCode;
  final masterCodeConstructed = XmlElement(XmlName('MasterCode'), [],
      masterCodeSerialized != null ? [XmlText(masterCodeSerialized)] : []);
  children.add(masterCodeConstructed);
  final hidden = instance.hidden;
  final hiddenSerialized = hidden;
  final hiddenConstructed = XmlElement(XmlName('Hidden'), [],
      hiddenSerialized != null ? [XmlText(hiddenSerialized)] : []);
  children.add(hiddenConstructed);
  final comboClass = instance.comboClass;
  final comboClassSerialized = comboClass;
  final comboClassConstructed = XmlElement(XmlName('ComboClass'), [],
      comboClassSerialized != null ? [XmlText(comboClassSerialized)] : []);
  children.add(comboClassConstructed);
  final instruction = instance.instruction;
  final instructionSerialized = instruction;
  final instructionConstructed = XmlElement(XmlName('Instruction'), [],
      instructionSerialized != null ? [XmlText(instructionSerialized)] : []);
  children.add(instructionConstructed);
  final userOrder = instance.userOrder;
  final userOrderSerialized = userOrder;
  final userOrderConstructed = XmlElement(XmlName('SalesRepName'), [],
      userOrderSerialized != null ? [XmlText(userOrderSerialized)] : []);
  children.add(userOrderConstructed);
  final tax = instance.tax;
  final taxSerialized = tax?.toString();
  final taxConstructed = XmlElement(XmlName('Tax'), [],
      taxSerialized != null ? [XmlText(taxSerialized)] : []);
  children.add(taxConstructed);
  final taxAmt = instance.taxAmt;
  final taxAmtSerialized = taxAmt?.toString();
  final taxAmtConstructed = XmlElement(XmlName('TaxAmt'), [],
      taxAmtSerialized != null ? [XmlText(taxAmtSerialized)] : []);
  children.add(taxAmtConstructed);
  return children;
}

XmlElement _$OrderDtoToXmlElement(OrderDto instance,
    {Map<String, String?> namespaces = const {}}) {
  return XmlElement(
      XmlName('OrderDto'),
      [
        ...namespaces.toXmlAttributes(),
        ...instance.toXmlAttributes(namespaces: namespaces)
      ],
      instance.toXmlChildren(namespaces: namespaces));
}
