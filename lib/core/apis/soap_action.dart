class SoapAction {
  static const domain = 'http://tempuri.org/';
  static const xmlns = 'xmlns';
  static const isSQLConnected = 'IsSQLConnected';
  static const isValidBizDate = 'IsValidBizDate';
  static const getUser = 'GetUser';
  static const getSections = 'GetSection';
  static const getTableBySection = 'GetTableListBySection';
  static const getMenus = 'GetPOSMenu';
  static const getSubMenus = 'GetSubMenu';
  static const getSubMenu = 'GetItemBySubMenuSelected';
  static const getCombos = 'GetItemComboBySubMenuSelected';
  static const getModifiers = 'GetModifierByModifierItem';
  static const getOrderId = 'GetOrderEditType';
  static const getOrders = 'GetEditOrderNumberByPOS';
  static const getNewOrderId = 'GetNewOrderNumberByPOS';
  static const sendOrders = 'SendOrder';
  static const openTable = 'UpdateTableStatus';
  static const getRemarks  = 'GetRemarkByItem';
  static const moveTable  = 'MoveTable';
  static const searchSubMenu  = 'SearchItemByName';
  static const getLoggedUser  = 'GetPosRegUser';
  static const setLoggedUser  = 'SetPosRegUser';
  static const checkOrder  = 'CheckBeforeSendOrder';
}
