class AppUrl{
  //base urls
  static const String _baseUrl = 'https://metapos.metapos.com.au/backoffice/public/api/qrpos/';
  static const String imageBaseUrl = 'https://metapos.metapos.com.au/backoffice/public/images/';

  //endpoints
  static String getCategory = '${_baseUrl}getCategory';
  static String getProduct = '${_baseUrl}getProduct';
  static String getProductDetail = '${_baseUrl}productDetailsQr';

  static String register = '${_baseUrl}regUser';
  static String loginUserVerifyOtp = '${_baseUrl}loginUserVerifyOtp';

}
