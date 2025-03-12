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
    return '$year${month.toString().padLeft(2, '0')}${day.toString().padLeft(2, '0')}';
  }

  String get toPassString {
    return '${(hour > 12 ? hour - 12 : hour).toString().padLeft(2, '0')}${day.toString().padLeft(2, '0')}${month.toString().padLeft(2, '0')}${year.toString().substring(2)}';
  }
}

extension DateTimeMayBeNullX on DateTime? {
  String? get toOrderString {
    if (this == null) return null;
    return '${this!.hour.toString().padLeft(2, '0')}:${this!.minute.toString().padLeft(2, '0')}';
  }
}

extension Mapx on Map<String, dynamic>? {
  String? get toStringOrder {
    String? result;
    if (this == null) return result;
    result = '';
    this!.forEach((key, value) {
      if (value is Map<String, dynamic>) {
        if (value.isEmpty) {
          result = '${result ?? ''}$key: {}~ ';
        } else {
          result = '${result ?? ''}$key: {${value.toStringOrder}}';
        }
      } else {
        result = '${result ?? ''}$key: $value~ ';
      }
    });
    return result;
  }
}
