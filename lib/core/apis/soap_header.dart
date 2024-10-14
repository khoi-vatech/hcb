class SoapHeader {
  SoapHeader._();
  static const String contentTypeKey = 'Content-Type';
  static const String contentTypeValue = 'text/xml; charset=utf-8';
  static const soapAction = 'SOAPAction';
  static const String soapActionValue = 'http://tempuri.org/';
  static Map<String, String> getHeaderWithAction(String action) => {
        contentTypeKey: 'text/xml; charset=utf-8',
        soapAction: soapActionValue + action,
      };
}
