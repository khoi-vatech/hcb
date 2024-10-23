import 'dart:math';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' hide TextDirection;

import '../common_widgets/data_model_widget.dart';
import '../entities/order_entity.dart';
import '../entities/view_model/data_model.dart';
import 'app_constants.dart';

part 'order_entity_constant.dart';

extension IntX on int {
  Color get toColorWithOpaque {
    int r = this & 0xFF;
    int g = (this >> 8) & 0xFF;
    int b = (this >> 16) & 0xFF;
    return Color.fromRGBO(r, g, b, 1);
  }

  String get toCurrency {
    String currency = NumberFormat.currency(
      locale: LocaleLangKey.vn,
      symbol: '',
    ).format(this);
    currency = currency.substring(0, currency.length - 1);
    return currency;
  }
}

extension StringX on String? {
  bool get fromYN {
    if (this?.toUpperCase() == 'Y') {
      return true;
    } else {
      return false;
    }
  }
}

extension DateTimeX on DateTime {
  String get toPosString {
    return '$year$month${day.toString().padLeft(2, '0')}';
  }
}
