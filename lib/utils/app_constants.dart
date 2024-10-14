import 'package:flutter/material.dart';
import '../entities/view_model/data_model.dart';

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

  static const List<DataModel> dataModels = [
    DataModel(width: 40, name: 'Q'),
    DataModel(width: 30),
    DataModel(width: 200, name: 'Name'),
    DataModel(width: 100, name: 'Price'),
    DataModel(width: 80, name: 'Disc'),
    DataModel(width: 120, name: 'Total'),
    DataModel(width: 50, name: 'Type'),
    DataModel(width: 100, name: 'Item Code'),
    DataModel(width: 250, name: 'Instruction'),
    DataModel(width: 100, name: 'Modifier'),
    DataModel(width: 120, name: 'Master Code'),
    DataModel(width: 80, name: 'Combo'),
    DataModel(width: 70, name: 'Hidden'),
    DataModel(width: 70, name: 'SegNo'),
    DataModel(width: 50, name: 'Tax'),
    DataModel(width: 100, name: 'Tax Amount'),
  ];
  static double get instructionPosition {
    double position = 0;
    for (var i = 0; i < dataModels.length; i++) {
      if (dataModels[i].name == 'Instruction') {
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
