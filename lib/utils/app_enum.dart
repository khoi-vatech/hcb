import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hcb/language/language.dart';
import 'package:hcb/utils/app_constants.dart';

enum TableStatus {
  available,
  reserved,
  temporaryCalculated;

  String get getName {
    switch (this) {
      case TableStatus.available:
        return LanguageKey.available.tr;
      case TableStatus.reserved:
        return LanguageKey.reserved.tr;
      case TableStatus.temporaryCalculated:
        return LanguageKey.temporaryCalculated.tr;
      default:
        return 'Unknown';
    }
  }
}

enum SettingMenu {
  configuration,
  changeLanguage;

  String get getName {
    switch (this) {
      case SettingMenu.configuration:
        return 'Configuration';
      case SettingMenu.changeLanguage:
        return 'Change Language';
      default:
        return 'Unknown';
    }
  }
}

enum LocaleType {
  english,
  vietnamese;

  String get getName {
    switch (this) {
      case LocaleType.english:
        return 'English';
      case LocaleType.vietnamese:
        return 'Tiếng Việt';
      default:
        return 'Unknown';
    }
  }

  Locale get getLocale {
    switch (this) {
      case LocaleType.english:
        return LocaleConstants.usLocale;
      case LocaleType.vietnamese:
        return LocaleConstants.vnLocale;
      default:
        return LocaleConstants.usLocale;
    }
  }
}

enum OrderLoadType {
  newOrder,
  editOrder;

  String get getName {
    switch (this) {
      case OrderLoadType.newOrder:
        return 'NewOrder';
      case OrderLoadType.editOrder:
        return 'EditOrder';
      default:
        return 'Unknown';
    }
  }
}
