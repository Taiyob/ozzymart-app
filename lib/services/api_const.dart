class ApiConstants {
  static String baseUrl = 'https://api.ozzymart.com.au/api';
  static String Url = 'api.ozzymart.com.au';
  static String usersLoginEndpoint = '/account/login';
  static String usersRegisterEndpoint = '/account/register';
  static String createOrder = '/order';
  static String allProducts = '/products/by-paging';
  static String searchProducts = '/products/by-paging';
  static String postCartItem = '/cart-item';
  static String getAllCarts = '/user/basic-info';
  static String productDetails = '/products/customer-product-details';
  static String categoryList = '/category-types/for-customer' ;
  static String getCountry = '/countries' ;
  static String getDivision = '/divisions/by-country' ;
  static String getDistrict = '/districts/by-division' ;
  static String getPoliceStation = '/police-stations/by-district' ;
  static String createAddress = '/address';
  // order
  static String previousOrderDetails = '/order-tracking';
  //mobile-transaction
  static String transactionEndpoint = '/mobile-transaction';
}


class Constants {
  static const String TOKEN = 'token';
  static const String  USERID  = 'userid';
  static const String  addressDefaultID = 'addressid';
  static const String  USERDATA = 'user_data';
}