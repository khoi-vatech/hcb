class ApiHost {
  ApiHost({
    this.domain = '171.244.203.203',
    this.path = 'V6BOService',
  });
  String domain;
  String path;
  String get getProtocol => 'http://';
  String get getHost => 'http://$domain/';
  String get subPath => 'V6BOService.asmx?';
  String get fullPath => 'http://$domain/$path/$subPath';
  String get testConnection => 'op=IsSQLConnected';
  String get checkValidDate => 'op=IsValidBizDate';
  String get login => 'op=GetUser';
  String get getSections => 'op=GetSection';
  String get getTablesBySection => 'op=GetTableListBySection';
  String get getMenus => 'op=GetPOSMenu';
  String get getSubMenus => 'op=GetSubMenu';
  String get getSubMenu => 'op=GetItemBySubMenuSelected';
  String get getCombos => 'op=GetItemComboBySubMenuSelected';
  String get getModifiers => 'op=GetModifierByModifierItem';
  String get getOrderId => 'op=GetOrderEditType';
  String get getOrders => 'op=GetEditOrderNumberByPOS';
  String get getNewOrderId => 'op=GetNewOrderNumberByPOS';
  String get sendOrders => 'op=SendOrder';
  String get openTable => 'op=UpdateTableStatus';
  String get getRemarks => 'op=GetRemarkByItem';
  String get searchSubMenu => 'op=op=SearchItemByName';
  String get moveTable => 'op=MoveTable';
  String get getLoggedUser => 'op=GetPosRegUser';
  String get setLoggedUser => 'op=SetPosRegUser';
  String get checkOrder => 'op=CheckBeforeSendOrder';
}
