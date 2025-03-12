import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../entities/view_model/data_model.dart';
import '../language/language.dart';

class LocaleConstants {
  LocaleConstants._();
  static const usLocale = Locale('en', 'US');
  static const vnLocale = Locale('vi', 'VN');
}

class LocaleLangKey {
  LocaleLangKey._();
  static const us = 'en';
  static const vn = 'vi';
}

class LocaleCountryKey {
  LocaleCountryKey._();
  static const us = 'US';
  static const vn = 'VN';
}

class IntConstant {
  IntConstant._();
  static const int opaqueColor = 4278190080;
}

class HeaderOrderTable {
  HeaderOrderTable._();

  static List<DataModel> dataModels = [
    DataModel(
      width: 100,
      name: LanguageKey.orderTime.tr,
      alignment: Alignment.center,
    ),
    DataModel(
      width: 70,
      name: LanguageKey.segNo.tr,
      alignment: Alignment.center,
    ),
    const DataModel(width: 30),
    DataModel(
      width: 250,
      name: LanguageKey.name.tr,
      alignment: Alignment.center,
    ),
    DataModel(
      width: 70,
      name: LanguageKey.quantityAbbr.tr,
      alignment: Alignment.center,
    ),
    DataModel(
      width: 100,
      name: LanguageKey.price.tr,
      alignment: Alignment.center,
    ),
    DataModel(
      width: 250,
      name: LanguageKey.remark.tr,
      alignment: Alignment.center,
    ),
    DataModel(
      width: 200,
      name: LanguageKey.userOrder.tr,
      alignment: Alignment.center,
    ),
    // DataModel(width: 100, name: LanguageKey.disc.tr),
    // DataModel(width: 120, name: LanguageKey.total.tr),
    // DataModel(width: 50, name: LanguageKey.type.tr),
    // DataModel(width: 150, name: LanguageKey.itemCode.tr),
    // DataModel(width: 100, name: LanguageKey.modifier.tr),
    // DataModel(width: 120, name: LanguageKey.masterCode.tr),
    // DataModel(width: 80, name: LanguageKey.combo.tr),
    // DataModel(width: 70, name: LanguageKey.hidden.tr),
    // DataModel(width: 70, name: LanguageKey.tax.tr),
    // DataModel(width: 100, name: LanguageKey.taxAmount.tr),
  ];
  static double get instructionPosition {
    double position = 0;
    for (var i = 0; i < dataModels.length; i++) {
      if (dataModels[i].name == LanguageKey.remark.tr) {
        return position;
      }
      if (i != 0) position++;
      position += dataModels[i].width;
    }
    return position;
  }

  static double get fullWidth => dataModels.fold(
      0, (previousValue, element) => previousValue + element.width + 1);
}
