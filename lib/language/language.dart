import 'package:get/get.dart';

import 'en.dart';
import 'vi.dart';

class LanguageKey {
  static const String login = 'login';
  static const String exit = 'exit';
  static const String available = 'available';
  static const String reserved = 'reserved';
  static const String temporaryCalculated = 'temporary_calculated';
  static const String unknown = 'unknown';
  static const String configuration = 'configuration';
  static const String changeLanguage = 'change_language';
  static const String testConnection = 'test_connection';
  static const String save = 'save';
  static const String close = 'close';
  static const String select = 'select';
  static const String cancel = 'cancel';
  static const String yes = 'yes';
  static const String no = 'no';
  static const String password = 'password';
  static const String table = 'table';
  static const String section = 'section';
  static const String quantity = 'quantity';
  static const String quantityAbbr = 'quantity_abbr';
  static const String maxTotalQuantity = 'max_total_quantity';
  static const String maxTotalQuantityExceeded = 'max_quantity_error';
  static const String equalTotalQuantity = 'equal_quantity_error';
  static const String messageNewOrderNotSave = 'message_new_order_not_save';
  static const String titleResendOrder = 'title_resend_order';
  static const String messageResendOrder = 'message_resend_order';
  static const String persons = 'persons';
  static const String total = 'total';
  static const String remark = 'remark';
  static const String send = 'send';
  static const String resend = 'resend';
  static const String delete = 'delete';
  static const String remove = 'remove';
  static const String add = 'add';
  static const String confirm = 'confirm';
  static const String name = 'name';
  static const String price = 'price';
  static const String disc = 'disc';
  static const String type = 'type';
  static const String itemCode = 'item_code';
  static const String instruction = 'instruction';
  static const String modifier = 'modifier';
  static const String masterCode = 'master_code';
  static const String combo = 'combo';
  static const String hidden = 'hidden';
  static const String segNo = 'seg_no';
  static const String tax = 'tax';
  static const String taxAmount = 'tax_amount';
  static const String selectOrder = 'select_order';
  static const String selectGroupedTable = 'select_grouped_table';
  static const String moveTable = 'move_table';
  static const String sampleRemark = 'sample_remark';
  static const String passwordIncorrect = 'password_incorrect';
  static const String passwordConfirm = 'password_confirm';
  static const String orderTime = 'order_time';
  static const String userOrder = 'user_order';

  // Error
  static const String error = 'error';
  static const String warning = 'warning';

  // Message
  static const String messageTestConnectionFail =
      'message_test_connection_fail';
  static const String messageTestConnectionSussess =
      'message_test_connection_sussess';
  static const String messageCantCheckValidDate =
      'message_cant_check_valid_date';
  static const String messageCheckValidDateFail =
      'message_check_valid_date_fail';
  static const String messageLoginFail = 'message_login_fail';
  static const String messageTableOpenByParams = 'message_table_open_by';
  static const String messageCantGetSections = 'message_cant_get_sections';
  static const String messageCantGetTables = 'message_cant_get_tables';
  static const String messageCantGetMenus = 'message_cant_get_menus';
  static const String messageCantGetSubMenus = 'message_cant_get_sub_menus';
  static const String messageCantGetSubMenuDetail =
      'message_cant_get_sub_menu_detail';
  static const String messageCantGetCombos = 'message_cant_get_combos';
  static const String messageCantGetModifiers = 'message_cant_get_modifiers';
  static const String messageCantGetOrders = 'message_cant_get_orders';
  static const String messageCantSendOrders = 'message_cant_send_orders';
  static const String messageCantGetNewOrderId =
      'message_cant_get_new_order_id';
  static const String messageCantMoveTable = 'message_cant_move_table';
  static const String messageCheckOrder = 'message_check_order';
}

class Language extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en': EnglishLanguage().generateLanguage(),
        'vi': ViLanguage().generateLanguage(),
      };
}
