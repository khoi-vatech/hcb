part of 'app_extensions.dart';

extension OrderEntityX on OrderEntity {
  double get remarkHeight {
    if (subMenuEntity?.remark?.isEmpty ?? true) {
      return 20;
    }
    final textSpan = TextSpan(
      text: subMenuEntity?.remark,
      style: _style,
    );
    final textPainter = TextPainter(
      text: textSpan,
      textScaler: TextScaler.noScaling,
      textDirection: TextDirection.ltr,
    )..layout(
        maxWidth: 230,
      );
    return textPainter.height;
  }

  double get heightWidget {
    final textSpan = TextSpan(
      text: getOrderWithCombosAndModifiersName,
      style: _style,
    );
    final textPainter = TextPainter(
      text: textSpan,
      textScaler: TextScaler.noScaling,
      textDirection: TextDirection.ltr,
    )..layout(
        maxWidth: 180,
      );
    return max(textPainter.height, remarkHeight);
  }

  String get getOrderWithCombosAndModifiersId {
    if (subMenuEntity?.combos?.isEmpty ?? true) {
      return subMenuEntity?.id ?? '';
    }
    final subMenuId = subMenuEntity?.id;
    List<String> comboListIdString = [];
    subMenuEntity?.combos?.forEach((combo) {
      // If combo has no modifiers
      if ((combo.modifiers?.isEmpty ?? true) &&
          (combo.modifierId?.isEmpty ?? true)) {
        if (combo.id != null) comboListIdString.add(combo.id!);
      }
      // If combo has modifiers empty
      else if (combo.isModifiersEmpty) {
        if (combo.id != null) comboListIdString.add(combo.id!);
      }
      // If combo has modifiers
      else {
        List<String> modifiersIdString = [];
        combo.modifiers?.forEach(
          (modifier) {
            if (modifier.quantity != 0 && modifier.quantity != null) {
              modifiersIdString.add(modifier.id ?? '');
            }
          },
        );
        comboListIdString.add(modifiersIdString.join('\n'));
      }
    });
    return '$subMenuId${'\n'}${comboListIdString.join('\n').trim()}';
  }

  String get getOrderWithCombosAndModifiersName {
    if (subMenuEntity?.combos?.isEmpty ?? true) {
      return subMenuEntity?.descName ?? '';
    }
    final subMenuName = subMenuEntity?.descName;
    List<String> comboListNameString = [];
    subMenuEntity?.combos?.forEach((combo) {
      // If combo has no modifiers
      if ((combo.modifiers?.isEmpty ?? true) &&
          (combo.modifierId?.isEmpty ?? true)) {
        if (combo.descName != null) comboListNameString.add(combo.descName!);
      }
      // If combo has modifiers empty
      else if (combo.isModifiersEmpty) {
        if (combo.descName != null) comboListNameString.add(combo.descName!);
      }
      // If combo has modifiers
      else {
        List<String> modifiersNameString = [];
        combo.modifiers?.forEach(
          (modifier) {
            if (modifier.quantity != 0 && modifier.quantity != null) {
              modifiersNameString.add(modifier.descName ?? '');
            }
          },
        );
        comboListNameString
            .add(modifiersNameString.join(isLocal ? '\n * ' : '\n'));
      }
    });
    return '$subMenuName${isLocal ? '\n * ' : '\n'}${comboListNameString.join(isLocal ? '\n * ' : '\n').trim()}';
  }

  String get getOrderWithCombosAndModifiersQuantity {
    if (subMenuEntity?.combos?.isEmpty ?? true) {
      return (quantity ?? 1).round().toString();
    }
    final subMenuQuantity = (quantity ?? 1).round().toString();
    List<String> comboListNameString = [];
    subMenuEntity?.combos?.forEach((combo) {
      // If combo has no modifiers
      if ((combo.modifiers?.isEmpty ?? true) &&
          (combo.modifierId?.isEmpty ?? true)) {
        if (combo.quantity != null) {
          comboListNameString.add(combo.quantity!.round().toString());
        }
      }
      // If combo has modifiers empty
      else if (combo.isModifiersEmpty) {
        comboListNameString.add(combo.quantity!.round().toString());
      }
      // If combo has modifiers
      else {
        List<String> modifiersQualityString = [];
        combo.modifiers?.forEach((modifier) {
          if (modifier.quantity != 0 && modifier.quantity != null) {
            modifiersQualityString.add(modifier.quantity!.round().toString());
          }
        });
        comboListNameString.add(modifiersQualityString.join('\n'));
      }
    });
    return '$subMenuQuantity\n${comboListNameString.join('\n')}';
  }

  String get getOrderWithCombosPrice {
    if (subMenuEntity?.combos?.isEmpty ?? true) {
      return (subMenuEntity?.price ?? 0).ceil().toCurrency;
    }
    final subMenuPrice = (subMenuEntity?.price ?? 0).ceil().toCurrency;
    List<String> comboListPriceString = [];
    subMenuEntity?.combos?.forEach((combo) {
      // If combo has no modifiers
      if ((combo.modifiers?.isEmpty ?? true) &&
          (combo.modifierId?.isEmpty ?? true)) {
        comboListPriceString.add((combo.price).ceil().toCurrency);
      }
      // If combo has modifiers empty
      else if (combo.isModifiersEmpty) {
        comboListPriceString.add((combo.price).ceil().toCurrency);
      }
      // If combo has modifiers
      else {
        List<String> modifiersPriceString = [];
        combo.modifiers?.forEach((modifier) {
          if (modifier.quantity != 0 && modifier.quantity != null) {
            modifiersPriceString.add((modifier.price ?? 0).ceil().toCurrency);
          }
        });
        comboListPriceString.add(modifiersPriceString.join('\n'));
      }
    });
    return '$subMenuPrice\n${comboListPriceString.join('\n')}';
  }

  String get getOrderWithCombosTotalPrice {
    if (subMenuEntity?.combos?.isEmpty ?? true) {
      return total.ceil().toCurrency;
    }
    final subMenuPrice = (subMenuEntity?.price ?? 0).ceil().toCurrency;
    List<String> comboListTotalPriceString = [];
    subMenuEntity?.combos?.forEach((combo) {
      // If combo has no modifiers
      if ((combo.modifiers?.isEmpty ?? true) &&
          (combo.modifierId?.isEmpty ?? true)) {
        comboListTotalPriceString.add(
          ((combo.quantity ?? 1) * 0).ceil().toCurrency,
        );
      }
      // If combo has modifiers empty
      else if (combo.isModifiersEmpty) {
        comboListTotalPriceString.add(
          ((combo.quantity ?? 1) * 0).ceil().toCurrency,
        );
      }
      // If combo has modifiers
      else {
        List<String> modifiersPriceString = [];
        combo.modifiers?.forEach((modifier) {
          if (modifier.quantity != 0 && modifier.quantity != null) {
            modifiersPriceString.add(
              ((modifier.price ?? 0) * (modifier.quantity ?? 1))
                  .ceil()
                  .toCurrency,
            );
          }
        });
        comboListTotalPriceString.add(modifiersPriceString.join('\n'));
      }
    });
    return '$subMenuPrice\n${comboListTotalPriceString.join('\n')}';
  }

  String get getOrderWithCombosAndModifiersType {
    if (subMenuEntity?.combos?.isEmpty ?? true) {
      return subMenuEntity?.type ?? 'N';
    }
    final subMenuType = subMenuEntity?.type;
    List<String> comboListTypeString = [];
    subMenuEntity?.combos?.forEach((combo) {
      // If combo has no modifiers
      if ((combo.modifiers?.isEmpty ?? true) &&
          (combo.modifierId?.isEmpty ?? true)) {
        comboListTypeString.add('M');
      }
      // If combo has modifiers empty
      else if (combo.isModifiersEmpty) {
        comboListTypeString.add('M');
      }
      // If combo has modifiers
      else {
        List<String> modifiersTypeString = [];
        combo.modifiers?.forEach((modifier) {
          if (modifier.quantity != 0 && modifier.quantity != null) {
            modifiersTypeString.add('M');
          }
        });
        comboListTypeString.add(modifiersTypeString.join('\n'));
      }
    });
    return '$subMenuType\n${comboListTypeString.join('\n')}';
  }

  String get getOrderWithCombosAndModifiersComboId {
    if (subMenuEntity?.combos?.isEmpty ?? true) {
      return subMenuEntity?.type ?? 'N';
    }
    final subMenuType = subMenuEntity?.type;
    List<String> comboListTypeString = [];
    subMenuEntity?.combos?.forEach((combo) {
      // If combo has no modifiers
      if ((combo.modifiers?.isEmpty ?? true) &&
          (combo.modifierId?.isEmpty ?? true)) {
        comboListTypeString.add('');
      }
      // If combo has modifiers empty
      else if (combo.isModifiersEmpty) {
      }
      // If combo has modifiers
      else {
        List<String> modifiersTypeString = [];
        combo.modifiers?.forEach((modifier) {
          if (modifier.quantity != 0 && modifier.quantity != null) {
            modifiersTypeString.add(combo.modifierId ?? '');
          }
        });
        comboListTypeString.add(modifiersTypeString.join('\n'));
      }
    });
    return '$subMenuType\n${comboListTypeString.join('\n')}';
  }

  String get getOrderWithCombosAndModifiersModId {
    if (subMenuEntity?.combos?.isEmpty ?? true) {
      return subMenuEntity?.type ?? '0';
    }

    List<String> comboListTypeString = [];
    subMenuEntity?.combos?.forEach((combo) {
      // If combo has no modifiers
      if ((combo.modifiers?.isEmpty ?? true) &&
          (combo.modifierId?.isEmpty ?? true)) {
        comboListTypeString.add('0');
      }
      // If combo has modifiers empty
      else if (combo.isModifiersEmpty) {
      }
      // If combo has modifiers
      else {
        List<String> modifiersTypeString = [];
        combo.modifiers?.forEach((modifier) {
          if (modifier.quantity != 0 && modifier.quantity != null) {
            modifiersTypeString.add(modifier.modifierCode ?? '');
          }
        });
        comboListTypeString.add(modifiersTypeString.join('\n'));
      }
    });
    return '0\n${comboListTypeString.join('\n')}';
  }

  String get getOrderWithCombosAndModifiersDisc {
    if (subMenuEntity?.combos?.isEmpty ?? true) {
      return '0';
    }
    const subMenuDisc = '0';
    List<String> comboListDiscString = [];
    subMenuEntity?.combos?.forEach((combo) {
      // If combo has no modifiers
      if ((combo.modifiers?.isEmpty ?? true) &&
          (combo.modifierId?.isEmpty ?? true)) {
        comboListDiscString.add('0');
      }
      // If combo has modifiers empty
      else if (combo.isModifiersEmpty) {
      }
      // If combo has modifiers
      else {
        List<String> modifiersDiscString = [];
        combo.modifiers?.forEach((modifier) {
          if (modifier.quantity != 0 && modifier.quantity != null) {
            modifiersDiscString.add('0');
          }
        });
        comboListDiscString.add(modifiersDiscString.join('\n'));
      }
    });
    return '$subMenuDisc\n${comboListDiscString.join('\n')}';
  }

  String get getOrderWithCombosAndModifiersMasterCode {
    if (subMenuEntity?.combos?.isEmpty ?? true) {
      return '';
    }
    const subMenuMasterCode = '';
    List<String> comboListMasterCodeString = [];
    subMenuEntity?.combos?.forEach((combo) {
      // If combo has no modifiers
      if ((combo.modifiers?.isEmpty ?? true) &&
          (combo.modifierId?.isEmpty ?? true)) {
        comboListMasterCodeString.add(subMenuEntity?.id ?? '');
      }
      // If combo has modifiers empty
      else if (combo.isModifiersEmpty) {
      }
      // If combo has modifiers
      else {
        List<String> modifiersMasterCodeString = [];
        combo.modifiers?.forEach((modifier) {
          if (modifier.quantity != 0 && modifier.quantity != null) {
            modifiersMasterCodeString.add(subMenuEntity?.id ?? '');
          }
        });
        comboListMasterCodeString.add(modifiersMasterCodeString.join('\n'));
      }
    });
    return '$subMenuMasterCode\n${comboListMasterCodeString.join('\n')}';
  }

  String get getOrderWithCombosAndModifiersTax {
    if (subMenuEntity?.combos?.isEmpty ?? true) {
      return '${(subMenuEntity?.tax ?? 0).ceil()}';
    }
    final subMenuTax = '${(subMenuEntity?.tax ?? 0).ceil()}';
    List<String> comboListTaxString = [];
    subMenuEntity?.combos?.forEach((combo) {
      // If combo has no modifiers
      if ((combo.modifiers?.isEmpty ?? true) &&
          (combo.modifierId?.isEmpty ?? true)) {
        comboListTaxString.add('${(subMenuEntity?.tax ?? 0).ceil()}');
      }
      // If combo has modifiers empty
      else if (combo.isModifiersEmpty) {
        comboListTaxString.add('${(subMenuEntity?.tax ?? 0).ceil()}');
      }
      // If combo has modifiers
      else {
        List<String> modifiersTaxString = [];
        combo.modifiers?.forEach((modifier) {
          if (modifier.quantity != 0 && modifier.quantity != null) {
            modifiersTaxString.add('${(subMenuEntity?.tax ?? 0).ceil()}');
          }
        });
        comboListTaxString.add(modifiersTaxString.join('\n'));
      }
    });
    return '$subMenuTax\n${comboListTaxString.join('\n')}';
  }

  String get getOrderWithCombosAndModifiersTaxAmount {
    if (subMenuEntity?.combos?.isEmpty ?? true) {
      return taxAmount.ceil().toCurrency;
    }
    final subMenuTaxAmount = taxAmount.ceil().toCurrency;
    List<String> comboListTaxAmountString = [];
    subMenuEntity?.combos?.forEach((combo) {
      // If combo has no modifiers
      if ((combo.modifiers?.isEmpty ?? true) &&
          (combo.modifierId?.isEmpty ?? true)) {
        comboListTaxAmountString.add(
            ((subMenuEntity?.tax ?? 0) * ((combo.quantity ?? 1) * 0) / 100)
                .ceil()
                .toCurrency);
      }
      // If combo has modifiers empty
      else if (combo.isModifiersEmpty) {
        comboListTaxAmountString.add(
            ((subMenuEntity?.tax ?? 0) * ((combo.quantity ?? 1) * 0) / 100)
                .ceil()
                .toCurrency);
      }
      // If combo has modifiers
      else {
        List<String> modifiersTaxAmountString = [];
        combo.modifiers?.forEach((modifier) {
          if (modifier.quantity != 0 && modifier.quantity != null) {
            modifiersTaxAmountString.add(
              ((subMenuEntity?.tax ?? 0) *
                      ((modifier.quantity ?? 1) * (modifier.price ?? 0)) /
                      100)
                  .ceil()
                  .toCurrency,
            );
          }
        });
        comboListTaxAmountString.add(modifiersTaxAmountString.join('\n'));
      }
    });
    return '$subMenuTaxAmount\n${comboListTaxAmountString.join('\n')}';
  }

  String get getOrderWithCombosAndModifiersSeqNo {
    if (subMenuEntity?.combos?.isEmpty ?? true) {
      return subMenuEntity?.seqNo.toString() ?? '0';
    }
    final subMenuSeqNo = subMenuEntity?.seqNo.toString() ?? '0';
    List<String> comboListSeqNoString = [];
    subMenuEntity?.combos?.forEach((combo) {
      // If combo has no modifiers
      if ((combo.modifiers?.isEmpty ?? true) &&
          (combo.modifierId?.isEmpty ?? true)) {
        comboListSeqNoString.add((combo.seqNo ?? 0).toString());
      }
      // If combo has modifiers empty
      else if (combo.isModifiersEmpty) {
        comboListSeqNoString.add((combo.seqNo ?? 0).toString());
      }
      // If combo has modifiers
      else {
        List<String> modifiersSeqNoString = [];
        combo.modifiers?.forEach((modifier) {
          if (modifier.quantity != 0 && modifier.quantity != null) {
            modifiersSeqNoString.add(modifier.seqNo.toString());
          }
        });
        comboListSeqNoString.add(modifiersSeqNoString.join('\n'));
      }
    });
    return '$subMenuSeqNo\n${comboListSeqNoString.join('\n')}';
  }

  String get getOrderWithCombosAndModifiersRemark {
    if (subMenuEntity?.combos?.isEmpty ?? true) {
      return subMenuEntity?.remark ?? '';
    }
    final subMenuRemark = subMenuEntity?.remark ?? '';
    List<String> comboListRemarkString = [];
    subMenuEntity?.combos?.forEach((combo) {
      // If combo has no modifiers
      if ((combo.modifiers?.isEmpty ?? true) &&
          (combo.modifierId?.isEmpty ?? true)) {
        final name = (combo.remark?.isEmpty ?? true)
            ? ''
            : '${isLocal ? '*' : ''}${combo.descName}: ';
        if (combo.remark?.isNotEmpty ?? false) {
          comboListRemarkString.add('$name${combo.remark}');
        }
      }
      // If combo has modifiers empty
      else if (combo.isModifiersEmpty) {
        final name = (combo.remark?.isEmpty ?? true)
            ? ''
            : '${isLocal ? '*' : ''}${combo.descName}: ';
        if (combo.remark?.isNotEmpty ?? false) {
          comboListRemarkString.add('$name${combo.remark}');
        }
      }
      // If combo has modifiers
      else {
        List<String> modifiersSeqNoString = [];
        combo.modifiers?.forEach((modifier) {
          if (modifier.quantity != 0 && modifier.quantity != null) {
            final name = (modifier.remark?.isEmpty ?? true)
                ? ''
                : '${isLocal ? '*' : ''}${modifier.descName}: ';
            if (modifier.remark?.isNotEmpty ?? false) {
              modifiersSeqNoString.add('$name${modifier.remark}');
            }
          }
        });
        comboListRemarkString.add(modifiersSeqNoString.join('\n'));
      }
    });
    return '$subMenuRemark${subMenuRemark.isEmpty ? '' : '\n'}${comboListRemarkString.join('\n')}';
  }

  TextStyle get _style => TextStyle(
        fontFamily: 'Roboto',
        textBaseline: TextBaseline.alphabetic,
        height: 1.4,
        fontSize: 14,
        fontWeight: FontWeight.w400,
        decoration:
            isCanceled ? TextDecoration.lineThrough : TextDecoration.none,
      );

  List<DataModelWidget> toRowDataWidget(bool isOldOrder) => [
        ...toRowData(isOldOrder).map(
          (dataModel) => DataModelWidget(dataModel: dataModel),
        ),
      ];

  List<DataModel> toRowData(bool isOldOrder) => [
        // Order time
        DataModel(
          width: 100,
          name: orderTime.toOrderString,
          textStyle: _style,
          alignment: Alignment.centerLeft,
        ),
        // Order seqNo
        DataModel(
          width: 70,
          name: getOrderWithCombosAndModifiersSeqNo,
          textStyle: _style,
          alignment: Alignment.centerLeft,
        ),
        // Order space
        DataModel(
          width: 30,
          textStyle: _style,
          alignment: Alignment.center,
          child: isOldOrder
              ? const Icon(
                  Icons.local_fire_department_rounded,
                  size: 24,
                  color: Colors.red,
                )
              : null,
        ),
        // Order name with combo list
        DataModel(
          width: 250,
          name: getOrderWithCombosAndModifiersName,
          textStyle: _style,
          alignment: Alignment.centerLeft,
        ),
        // Order quantity
        DataModel(
          width: 70,
          name: getOrderWithCombosAndModifiersQuantity,
          textStyle: _style,
          alignment: Alignment.centerLeft,
        ),
        // Order price
        DataModel(
          width: 100,
          name: getOrderWithCombosPrice,
          textStyle: _style,
          alignment: Alignment.centerLeft,
        ),
        // Order instruction
        DataModel(
          width: 250,
          name: getOrderWithCombosAndModifiersRemark,
          textStyle: _style,
          alignment: Alignment.centerLeft,
        ),
        // Order name
        DataModel(
          width: 200,
          name: userOrder ?? '',
          textStyle: _style,
          alignment: Alignment.centerLeft,
        ),
        // DataModel(
        //   width: 100,
        //   name: getOrderWithCombosAndModifiersDisc,
        //   textStyle: _style,
        //   alignment: Alignment.centerLeft,
        // ),
        // DataModel(
        //   width: 120,
        //   name: getOrderWithCombosTotalPrice,
        //   textStyle: _style,
        //   alignment: Alignment.centerLeft,
        // ),
        // DataModel(
        //   width: 50,
        //   name: getOrderWithCombosAndModifiersType,
        //   alignment: Alignment.center,
        //   textStyle: _style,
        // ),
        // DataModel(
        //   width: 150,
        //   name: getOrderWithCombosAndModifiersId,
        //   alignment: Alignment.centerLeft,
        //   textStyle: _style,
        // ),
        // DataModel(
        //   width: 100,
        //   name: getOrderWithCombosAndModifiersModId,
        //   alignment: Alignment.center,
        //   textStyle: _style,
        // ),
        // DataModel(
        //   width: 120,
        //   name: getOrderWithCombosAndModifiersMasterCode,
        //   textStyle: _style,
        // ),
        // DataModel(
        //   width: 80,
        //   name: getOrderWithCombosAndModifiersComboId,
        //   textStyle: _style,
        //   alignment: Alignment.center,
        // ),
        // DataModel(
        //   width: 70,
        //   name: '',
        //   textStyle: _style,
        // ),
        // DataModel(
        //   width: 70,
        //   name: getOrderWithCombosAndModifiersSeqNo,
        //   alignment: Alignment.centerLeft,
        //   textStyle: _style,
        // ),
        // DataModel(
        //   width: 70,
        //   name: getOrderWithCombosAndModifiersTax,
        //   textStyle: _style,
        //   alignment: Alignment.center,
        // ),
        // DataModel(
        //   width: 100,
        //   name: getOrderWithCombosAndModifiersTaxAmount,
        //   textStyle: _style,
        //   alignment: Alignment.centerLeft,
        // ),
      ];

  List<Map<String, String>> get toListStringOrder {
    if (subMenuEntity?.combos?.isEmpty ?? true) {
      return [
        toMapProps(
          quantity: (quantity ?? 1).toString(),
          print: '',
          name: subMenuEntity?.descName ?? '',
          price: subMenuEntity?.price?.toInt().toString() ?? '0',
          discountAm: '0',
          total: total.toInt().toString(),
          itemType: subMenuEntity?.type ?? 'N',
          itemCode: subMenuEntity?.id ?? '',
          modifierInt: '0',
          masterCode: '',
          comboClass: '',
          hidden: '',
          instruction: subMenuEntity?.remark ?? '',
          seqNo: (subMenuEntity?.seqNo ?? 0).toString(),
          promoCode: '',
          promoClass: '0',
          pkgPrice: '0',
          pkgQty: '0',
          pkgItems: '0',
          blanket: '',
          tax: subMenuEntity?.tax?.toInt().toString() ?? '0',
          taxAmt: taxAmount.toInt().toString(),
        )
      ];
    }
    final subMenu = toMapProps(
      quantity: (quantity ?? 1).toString(),
      print: '',
      name: subMenuEntity?.descName ?? '',
      price: subMenuEntity?.price?.toInt().toString() ?? '0',
      discountAm: '0',
      total: total.toInt().toString(),
      itemType: subMenuEntity?.type ?? 'C',
      itemCode: subMenuEntity?.id ?? '',
      modifierInt: '0',
      masterCode: '',
      comboClass: '',
      hidden: '',
      instruction: subMenuEntity?.remark ?? '',
      seqNo: (subMenuEntity?.seqNo ?? 0).toString(),
      promoCode: '',
      promoClass: '0',
      pkgPrice: '0',
      pkgQty: '0',
      pkgItems: '0',
      blanket: '',
      tax: subMenuEntity?.tax?.toInt().toString() ?? '0',
      taxAmt: taxAmount.toInt().toString(),
    );
    List<Map<String, String>> comboListTypeString = [];
    subMenuEntity?.combos?.forEach((combo) {
      // If combo has no modifiers
      if ((combo.modifiers?.isEmpty ?? true) &&
          (combo.modifierId?.isEmpty ?? true)) {
        int comboTaxAmount =
            (combo.quantity ?? 1) * 0 * (subMenuEntity?.tax?.toInt() ?? 0);
        comboListTypeString.add(toMapProps(
          quantity: (combo.quantity ?? 1).toString(),
          print: '',
          name:
              '${(combo.descName ?? '').startsWith('*') ? '' : '*'}${combo.descName ?? ''}',
          price: combo.price.toInt().toString(),
          discountAm: '0',
          total: ((combo.quantity ?? 1) * combo.price.toInt()).toString(),
          itemType: 'M',
          itemCode: combo.id ?? '',
          modifierInt: '0',
          masterCode: subMenuEntity?.id ?? '',
          comboClass: '',
          hidden: (combo.hidden ?? false) ? 'Y' : 'N',
          instruction: combo.remark ?? '',
          seqNo: (combo.seqNo ?? 0).toString(),
          promoCode: '',
          promoClass: '0',
          pkgPrice: '0',
          pkgQty: '0',
          pkgItems: '0',
          blanket: '',
          tax: subMenuEntity?.tax?.toInt().toString() ?? '0',
          taxAmt: comboTaxAmount.toString(),
        ));
      }
      // If combo has modifiers empty
      else if (combo.isModifiersEmpty) {
      }
      // If combo has modifiers
      else {
        List<Map<String, String>> modifiersTypeString = [];
        combo.modifiers?.forEach((modifier) {
          if (modifier.quantity != 0 && modifier.quantity != null) {
            int modifierTaxAmount = ((modifier.quantity ?? 1) *
                    (modifier.price ?? 0) *
                    (subMenuEntity?.tax?.toInt() ?? 0) /
                    100)
                .toInt();
            modifiersTypeString.add(toMapProps(
              quantity: ((modifier.quantity ?? 1).toInt()).toString(),
              print: '',
              name:
                  '${(modifier.descName ?? '').startsWith('*') ? '' : '*'}${modifier.descName ?? ''}',
              price: modifier.price?.toInt().toString() ?? '0',
              discountAm: '0',
              total: ((modifier.price ?? 0) * (modifier.quantity ?? 1))
                  .toInt()
                  .toString(),
              itemType: 'M',
              itemCode: modifier.id ?? '',
              modifierInt: '0',
              masterCode: subMenuEntity?.id ?? '',
              comboClass: modifier.modifierCode ?? '',
              hidden: (combo.hidden ?? false) ? 'Y' : 'N',
              instruction: modifier.remark ?? '',
              seqNo: (modifier.seqNo ?? 0).toString(),
              promoCode: '',
              promoClass: '0',
              pkgPrice: '0',
              pkgQty: '0',
              pkgItems: '0',
              blanket: '',
              tax: subMenuEntity?.tax?.toInt().toString() ?? '0',
              taxAmt: modifierTaxAmount.toString(),
            ));
          }
        });
        comboListTypeString.addAll(modifiersTypeString);
      }
    });
    return [subMenu, ...comboListTypeString];
  }

  List<Map<String, String>> get toListStringOrderChecking {
    if (subMenuEntity?.combos?.isEmpty ?? true) {
      return [
        toMapPropsChecking(
          quantity: (quantity ?? 1).toString(),
          name: subMenuEntity?.descName ?? '',
          itemCode: subMenuEntity?.id ?? '',
        )
      ];
    }
    final subMenu = toMapPropsChecking(
      quantity: (quantity ?? 1).toString(),
      name: subMenuEntity?.descName ?? '',
      itemCode: subMenuEntity?.id ?? '',
    );
    List<Map<String, String>> comboListTypeString = [];
    subMenuEntity?.combos?.forEach((combo) {
      // If combo has no modifiers
      if ((combo.modifiers?.isEmpty ?? true) &&
          (combo.modifierId?.isEmpty ?? true)) {
        comboListTypeString.add(toMapPropsChecking(
          quantity: (combo.quantity ?? 1).toString(),
          name:
              '${(combo.descName ?? '').startsWith('*') ? '' : '*'}${combo.descName ?? ''}',
          itemCode: combo.id ?? '',
        ));
      }
      // If combo has modifiers empty
      else if (combo.isModifiersEmpty) {
      }
      // If combo has modifiers
      else {
        List<Map<String, String>> modifiersTypeString = [];
        combo.modifiers?.forEach((modifier) {
          if (modifier.quantity != 0 && modifier.quantity != null) {
            modifiersTypeString.add(toMapPropsChecking(
              quantity: ((modifier.quantity ?? 1).toInt()).toString(),
              name:
                  '${(modifier.descName ?? '').startsWith('*') ? '' : '*'}${modifier.descName ?? ''}',
              itemCode: modifier.id ?? '',
            ));
          }
        });
        comboListTypeString.addAll(modifiersTypeString);
      }
    });
    return [subMenu, ...comboListTypeString];
  }

  Map<String, String> toMapProps({
    required String quantity,
    required String print,
    required String name,
    required String price,
    required String discountAm,
    required String total,
    required String itemType,
    required String itemCode,
    required String modifierInt,
    required String masterCode,
    required String comboClass,
    required String hidden,
    required String instruction,
    required String seqNo,
    required String promoCode,
    required String promoClass,
    required String pkgPrice,
    required String pkgQty,
    required String pkgItems,
    required String blanket,
    required String tax,
    required String taxAmt,
  }) {
    return {
      'quantity': quantity,
      'print': print,
      'name': name,
      'price': price,
      'discountAm': discountAm,
      'total': total,
      'itemType': itemType,
      'itemCode': itemCode,
      'modifierInt': modifierInt,
      'masterCode': masterCode,
      'comboClass': comboClass,
      'hidden': hidden,
      'instruction': instruction,
      'seqNo': seqNo,
      'promoCode': promoCode,
      'promoClass': promoClass,
      'pkgPrice': pkgPrice,
      '`pkgQty`': pkgQty,
      'pkgItems': pkgItems,
      'blanket': blanket,
      'tax': tax,
      'taxAmt': taxAmt,
    };
  }

  Map<String, String> toMapPropsChecking({
    required String itemCode,
    required String name,
    required String quantity,
  }) {
    return {
      'itemCode': itemCode,
      'name': name,
      'quantity': quantity,
    };
  }
}
