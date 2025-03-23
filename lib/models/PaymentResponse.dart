import 'dart:convert';
/// isSuccess : true
/// statusCode : 200
/// data : {"store_id":"ozzym63172c2dbb3fe","store_passwd":"ozzym63172c2dbb3fe@ssl","total_amount":170.0,"currency":"BDT","tran_id":"b560ebf8-0a94-42aa-d7b3-08daed70afc0","success_url":"","fail_url":"","cancel_url":"","ipn_url":"https://api.ozzymart.com.au/api/payment-notification","multi_card_name":"","allowed_bin":"","emi_option":0,"emi_max_inst_option":0,"emi_selected_inst":0,"emi_allow_only":0,"cus_name":"admin123 admin123","cus_email":"rahat202@gmail.com","cus_add1":"Mirpur Mirpur","cus_add2":"","cus_city":"Dhaka","cus_state":"","cus_postcode":"3456","cus_country":"Bangladesh","cus_phone":"01712166516","cus_fax":"","shipping_method":"NO","num_of_item":1,"ship_name":"","ship_add1":"","ship_add2":"","ship_city":"","ship_state":"","ship_postcode":"","ship_country":"","product_name":"product name","product_category":"product category","product_profile":"product profile","hours_till_departure":"","flight_type":"","pnr":"","journey_from_to":"","third_party_booking":"","hotel_name":"","length_of_stay":"","check_in_time":"","hotel_city":"","product_type":"","topup_number":"","country_topup":"","cart":"","product_amount":0.0,"vat":0.0,"discount_amount":0.0,"convenience_fee":0.0,"value_a":"d03ad8bc-5f67-448c-d7aa-08daed70afc0","value_b":"","value_c":"","value_d":""}
/// errors : ["",""]

PaymentResponse paymentResponseFromJson(String str) => PaymentResponse.fromJson(json.decode(str));
String paymentResponseToJson(PaymentResponse data) => json.encode(data.toJson());
class PaymentResponse {
  PaymentResponse({
      bool? isSuccess, 
      num? statusCode,
      PaymentData? data,
      List<String>? errors,}){
    _isSuccess = isSuccess;
    _statusCode = statusCode;
    _data = data;
    _errors = errors;
}

  PaymentResponse.fromJson(dynamic json) {
    _isSuccess = json['isSuccess'];
    _statusCode = json['statusCode'];
    _data = json['data'] != null ? PaymentData.fromJson(json['data']) : null;
    _errors = json['errors'] != null ? json['errors'].cast<String>() : [];
  }
  bool? _isSuccess;
  num? _statusCode;
  PaymentData? _data;
  List<String>? _errors;
PaymentResponse copyWith({  bool? isSuccess,
  num? statusCode,
  PaymentData? data,
  List<String>? errors,
}) => PaymentResponse(  isSuccess: isSuccess ?? _isSuccess,
  statusCode: statusCode ?? _statusCode,
  data: data ?? _data,
  errors: errors ?? _errors,
);
  bool? get isSuccess => _isSuccess;
  num? get statusCode => _statusCode;
  PaymentData? get data => _data;
  List<String>? get errors => _errors;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['isSuccess'] = _isSuccess;
    map['statusCode'] = _statusCode;
    if (_data != null) {
      map['data'] = _data?.toJson();
    }
    map['errors'] = _errors;
    return map;
  }

}

/// store_id : "ozzym63172c2dbb3fe"
/// store_passwd : "ozzym63172c2dbb3fe@ssl"
/// total_amount : 170.0
/// currency : "BDT"
/// tran_id : "b560ebf8-0a94-42aa-d7b3-08daed70afc0"
/// success_url : ""
/// fail_url : ""
/// cancel_url : ""
/// ipn_url : "https://api.ozzymart.com.au/api/payment-notification"
/// multi_card_name : ""
/// allowed_bin : ""
/// emi_option : 0
/// emi_max_inst_option : 0
/// emi_selected_inst : 0
/// emi_allow_only : 0
/// cus_name : "admin123 admin123"
/// cus_email : "rahat202@gmail.com"
/// cus_add1 : "Mirpur Mirpur"
/// cus_add2 : ""
/// cus_city : "Dhaka"
/// cus_state : ""
/// cus_postcode : "3456"
/// cus_country : "Bangladesh"
/// cus_phone : "01712166516"
/// cus_fax : ""
/// shipping_method : "NO"
/// num_of_item : 1
/// ship_name : ""
/// ship_add1 : ""
/// ship_add2 : ""
/// ship_city : ""
/// ship_state : ""
/// ship_postcode : ""
/// ship_country : ""
/// product_name : "product name"
/// product_category : "product category"
/// product_profile : "product profile"
/// hours_till_departure : ""
/// flight_type : ""
/// pnr : ""
/// journey_from_to : ""
/// third_party_booking : ""
/// hotel_name : ""
/// length_of_stay : ""
/// check_in_time : ""
/// hotel_city : ""
/// product_type : ""
/// topup_number : ""
/// country_topup : ""
/// cart : ""
/// product_amount : 0.0
/// vat : 0.0
/// discount_amount : 0.0
/// convenience_fee : 0.0
/// value_a : "d03ad8bc-5f67-448c-d7aa-08daed70afc0"
/// value_b : ""
/// value_c : ""
/// value_d : ""

PaymentData dataFromJson(String str) => PaymentData.fromJson(json.decode(str));
String dataToJson(PaymentData data) => json.encode(data.toJson());
class PaymentData {
  Data({
      String? storeId, 
      String? storePasswd, 
      num? totalAmount, 
      String? currency, 
      String? tranId, 
      String? successUrl, 
      String? failUrl, 
      String? cancelUrl, 
      String? ipnUrl, 
      String? multiCardName, 
      String? allowedBin, 
      num? emiOption, 
      num? emiMaxInstOption, 
      num? emiSelectedInst, 
      num? emiAllowOnly, 
      String? cusName, 
      String? cusEmail, 
      String? cusAdd1, 
      String? cusAdd2, 
      String? cusCity, 
      String? cusState, 
      String? cusPostcode, 
      String? cusCountry, 
      String? cusPhone, 
      String? cusFax, 
      String? shippingMethod, 
      num? numOfItem, 
      String? shipName, 
      String? shipAdd1, 
      String? shipAdd2, 
      String? shipCity, 
      String? shipState, 
      String? shipPostcode, 
      String? shipCountry, 
      String? productName, 
      String? productCategory, 
      String? productProfile, 
      String? hoursTillDeparture, 
      String? flightType, 
      String? pnr, 
      String? journeyFromTo, 
      String? thirdPartyBooking, 
      String? hotelName, 
      String? lengthOfStay, 
      String? checkInTime, 
      String? hotelCity, 
      String? productType, 
      String? topupNumber, 
      String? countryTopup, 
      String? cart, 
      num? productAmount, 
      num? vat, 
      num? discountAmount, 
      num? convenienceFee, 
      String? valueA, 
      String? valueB, 
      String? valueC, 
      String? valueD,}){
    _storeId = storeId;
    _storePasswd = storePasswd;
    _totalAmount = totalAmount;
    _currency = currency;
    _tranId = tranId;
    _successUrl = successUrl;
    _failUrl = failUrl;
    _cancelUrl = cancelUrl;
    _ipnUrl = ipnUrl;
    _multiCardName = multiCardName;
    _allowedBin = allowedBin;
    _emiOption = emiOption;
    _emiMaxInstOption = emiMaxInstOption;
    _emiSelectedInst = emiSelectedInst;
    _emiAllowOnly = emiAllowOnly;
    _cusName = cusName;
    _cusEmail = cusEmail;
    _cusAdd1 = cusAdd1;
    _cusAdd2 = cusAdd2;
    _cusCity = cusCity;
    _cusState = cusState;
    _cusPostcode = cusPostcode;
    _cusCountry = cusCountry;
    _cusPhone = cusPhone;
    _cusFax = cusFax;
    _shippingMethod = shippingMethod;
    _numOfItem = numOfItem;
    _shipName = shipName;
    _shipAdd1 = shipAdd1;
    _shipAdd2 = shipAdd2;
    _shipCity = shipCity;
    _shipState = shipState;
    _shipPostcode = shipPostcode;
    _shipCountry = shipCountry;
    _productName = productName;
    _productCategory = productCategory;
    _productProfile = productProfile;
    _hoursTillDeparture = hoursTillDeparture;
    _flightType = flightType;
    _pnr = pnr;
    _journeyFromTo = journeyFromTo;
    _thirdPartyBooking = thirdPartyBooking;
    _hotelName = hotelName;
    _lengthOfStay = lengthOfStay;
    _checkInTime = checkInTime;
    _hotelCity = hotelCity;
    _productType = productType;
    _topupNumber = topupNumber;
    _countryTopup = countryTopup;
    _cart = cart;
    _productAmount = productAmount;
    _vat = vat;
    _discountAmount = discountAmount;
    _convenienceFee = convenienceFee;
    _valueA = valueA;
    _valueB = valueB;
    _valueC = valueC;
    _valueD = valueD;
}

  PaymentData.fromJson(dynamic json) {
    _storeId = json['store_id'];
    _storePasswd = json['store_passwd'];
    _totalAmount = json['total_amount'];
    _currency = json['currency'];
    _tranId = json['tran_id'];
    _successUrl = json['success_url'];
    _failUrl = json['fail_url'];
    _cancelUrl = json['cancel_url'];
    _ipnUrl = json['ipn_url'];
    _multiCardName = json['multi_card_name'];
    _allowedBin = json['allowed_bin'];
    _emiOption = json['emi_option'];
    _emiMaxInstOption = json['emi_max_inst_option'];
    _emiSelectedInst = json['emi_selected_inst'];
    _emiAllowOnly = json['emi_allow_only'];
    _cusName = json['cus_name'];
    _cusEmail = json['cus_email'];
    _cusAdd1 = json['cus_add1'];
    _cusAdd2 = json['cus_add2'];
    _cusCity = json['cus_city'];
    _cusState = json['cus_state'];
    _cusPostcode = json['cus_postcode'];
    _cusCountry = json['cus_country'];
    _cusPhone = json['cus_phone'];
    _cusFax = json['cus_fax'];
    _shippingMethod = json['shipping_method'];
    _numOfItem = json['num_of_item'];
    _shipName = json['ship_name'];
    _shipAdd1 = json['ship_add1'];
    _shipAdd2 = json['ship_add2'];
    _shipCity = json['ship_city'];
    _shipState = json['ship_state'];
    _shipPostcode = json['ship_postcode'];
    _shipCountry = json['ship_country'];
    _productName = json['product_name'];
    _productCategory = json['product_category'];
    _productProfile = json['product_profile'];
    _hoursTillDeparture = json['hours_till_departure'];
    _flightType = json['flight_type'];
    _pnr = json['pnr'];
    _journeyFromTo = json['journey_from_to'];
    _thirdPartyBooking = json['third_party_booking'];
    _hotelName = json['hotel_name'];
    _lengthOfStay = json['length_of_stay'];
    _checkInTime = json['check_in_time'];
    _hotelCity = json['hotel_city'];
    _productType = json['product_type'];
    _topupNumber = json['topup_number'];
    _countryTopup = json['country_topup'];
    _cart = json['cart'];
    _productAmount = json['product_amount'];
    _vat = json['vat'];
    _discountAmount = json['discount_amount'];
    _convenienceFee = json['convenience_fee'];
    _valueA = json['value_a'];
    _valueB = json['value_b'];
    _valueC = json['value_c'];
    _valueD = json['value_d'];
  }
  String? _storeId;
  String? _storePasswd;
  num? _totalAmount;
  String? _currency;
  String? _tranId;
  String? _successUrl;
  String? _failUrl;
  String? _cancelUrl;
  String? _ipnUrl;
  String? _multiCardName;
  String? _allowedBin;
  num? _emiOption;
  num? _emiMaxInstOption;
  num? _emiSelectedInst;
  num? _emiAllowOnly;
  String? _cusName;
  String? _cusEmail;
  String? _cusAdd1;
  String? _cusAdd2;
  String? _cusCity;
  String? _cusState;
  String? _cusPostcode;
  String? _cusCountry;
  String? _cusPhone;
  String? _cusFax;
  String? _shippingMethod;
  num? _numOfItem;
  String? _shipName;
  String? _shipAdd1;
  String? _shipAdd2;
  String? _shipCity;
  String? _shipState;
  String? _shipPostcode;
  String? _shipCountry;
  String? _productName;
  String? _productCategory;
  String? _productProfile;
  String? _hoursTillDeparture;
  String? _flightType;
  String? _pnr;
  String? _journeyFromTo;
  String? _thirdPartyBooking;
  String? _hotelName;
  String? _lengthOfStay;
  String? _checkInTime;
  String? _hotelCity;
  String? _productType;
  String? _topupNumber;
  String? _countryTopup;
  String? _cart;
  num? _productAmount;
  num? _vat;
  num? _discountAmount;
  num? _convenienceFee;
  String? _valueA;
  String? _valueB;
  String? _valueC;
  String? _valueD;
  PaymentData copyWith({  String? storeId,
  String? storePasswd,
  num? totalAmount,
  String? currency,
  String? tranId,
  String? successUrl,
  String? failUrl,
  String? cancelUrl,
  String? ipnUrl,
  String? multiCardName,
  String? allowedBin,
  num? emiOption,
  num? emiMaxInstOption,
  num? emiSelectedInst,
  num? emiAllowOnly,
  String? cusName,
  String? cusEmail,
  String? cusAdd1,
  String? cusAdd2,
  String? cusCity,
  String? cusState,
  String? cusPostcode,
  String? cusCountry,
  String? cusPhone,
  String? cusFax,
  String? shippingMethod,
  num? numOfItem,
  String? shipName,
  String? shipAdd1,
  String? shipAdd2,
  String? shipCity,
  String? shipState,
  String? shipPostcode,
  String? shipCountry,
  String? productName,
  String? productCategory,
  String? productProfile,
  String? hoursTillDeparture,
  String? flightType,
  String? pnr,
  String? journeyFromTo,
  String? thirdPartyBooking,
  String? hotelName,
  String? lengthOfStay,
  String? checkInTime,
  String? hotelCity,
  String? productType,
  String? topupNumber,
  String? countryTopup,
  String? cart,
  num? productAmount,
  num? vat,
  num? discountAmount,
  num? convenienceFee,
  String? valueA,
  String? valueB,
  String? valueC,
  String? valueD,
}) => Data(  storeId: storeId ?? _storeId,
  storePasswd: storePasswd ?? _storePasswd,
  totalAmount: totalAmount ?? _totalAmount,
  currency: currency ?? _currency,
  tranId: tranId ?? _tranId,
  successUrl: successUrl ?? _successUrl,
  failUrl: failUrl ?? _failUrl,
  cancelUrl: cancelUrl ?? _cancelUrl,
  ipnUrl: ipnUrl ?? _ipnUrl,
  multiCardName: multiCardName ?? _multiCardName,
  allowedBin: allowedBin ?? _allowedBin,
  emiOption: emiOption ?? _emiOption,
  emiMaxInstOption: emiMaxInstOption ?? _emiMaxInstOption,
  emiSelectedInst: emiSelectedInst ?? _emiSelectedInst,
  emiAllowOnly: emiAllowOnly ?? _emiAllowOnly,
  cusName: cusName ?? _cusName,
  cusEmail: cusEmail ?? _cusEmail,
  cusAdd1: cusAdd1 ?? _cusAdd1,
  cusAdd2: cusAdd2 ?? _cusAdd2,
  cusCity: cusCity ?? _cusCity,
  cusState: cusState ?? _cusState,
  cusPostcode: cusPostcode ?? _cusPostcode,
  cusCountry: cusCountry ?? _cusCountry,
  cusPhone: cusPhone ?? _cusPhone,
  cusFax: cusFax ?? _cusFax,
  shippingMethod: shippingMethod ?? _shippingMethod,
  numOfItem: numOfItem ?? _numOfItem,
  shipName: shipName ?? _shipName,
  shipAdd1: shipAdd1 ?? _shipAdd1,
  shipAdd2: shipAdd2 ?? _shipAdd2,
  shipCity: shipCity ?? _shipCity,
  shipState: shipState ?? _shipState,
  shipPostcode: shipPostcode ?? _shipPostcode,
  shipCountry: shipCountry ?? _shipCountry,
  productName: productName ?? _productName,
  productCategory: productCategory ?? _productCategory,
  productProfile: productProfile ?? _productProfile,
  hoursTillDeparture: hoursTillDeparture ?? _hoursTillDeparture,
  flightType: flightType ?? _flightType,
  pnr: pnr ?? _pnr,
  journeyFromTo: journeyFromTo ?? _journeyFromTo,
  thirdPartyBooking: thirdPartyBooking ?? _thirdPartyBooking,
  hotelName: hotelName ?? _hotelName,
  lengthOfStay: lengthOfStay ?? _lengthOfStay,
  checkInTime: checkInTime ?? _checkInTime,
  hotelCity: hotelCity ?? _hotelCity,
  productType: productType ?? _productType,
  topupNumber: topupNumber ?? _topupNumber,
  countryTopup: countryTopup ?? _countryTopup,
  cart: cart ?? _cart,
  productAmount: productAmount ?? _productAmount,
  vat: vat ?? _vat,
  discountAmount: discountAmount ?? _discountAmount,
  convenienceFee: convenienceFee ?? _convenienceFee,
  valueA: valueA ?? _valueA,
  valueB: valueB ?? _valueB,
  valueC: valueC ?? _valueC,
  valueD: valueD ?? _valueD,
);
  String? get storeId => _storeId;
  String? get storePasswd => _storePasswd;
  num? get totalAmount => _totalAmount;
  String? get currency => _currency;
  String? get tranId => _tranId;
  String? get successUrl => _successUrl;
  String? get failUrl => _failUrl;
  String? get cancelUrl => _cancelUrl;
  String? get ipnUrl => _ipnUrl;
  String? get multiCardName => _multiCardName;
  String? get allowedBin => _allowedBin;
  num? get emiOption => _emiOption;
  num? get emiMaxInstOption => _emiMaxInstOption;
  num? get emiSelectedInst => _emiSelectedInst;
  num? get emiAllowOnly => _emiAllowOnly;
  String? get cusName => _cusName;
  String? get cusEmail => _cusEmail;
  String? get cusAdd1 => _cusAdd1;
  String? get cusAdd2 => _cusAdd2;
  String? get cusCity => _cusCity;
  String? get cusState => _cusState;
  String? get cusPostcode => _cusPostcode;
  String? get cusCountry => _cusCountry;
  String? get cusPhone => _cusPhone;
  String? get cusFax => _cusFax;
  String? get shippingMethod => _shippingMethod;
  num? get numOfItem => _numOfItem;
  String? get shipName => _shipName;
  String? get shipAdd1 => _shipAdd1;
  String? get shipAdd2 => _shipAdd2;
  String? get shipCity => _shipCity;
  String? get shipState => _shipState;
  String? get shipPostcode => _shipPostcode;
  String? get shipCountry => _shipCountry;
  String? get productName => _productName;
  String? get productCategory => _productCategory;
  String? get productProfile => _productProfile;
  String? get hoursTillDeparture => _hoursTillDeparture;
  String? get flightType => _flightType;
  String? get pnr => _pnr;
  String? get journeyFromTo => _journeyFromTo;
  String? get thirdPartyBooking => _thirdPartyBooking;
  String? get hotelName => _hotelName;
  String? get lengthOfStay => _lengthOfStay;
  String? get checkInTime => _checkInTime;
  String? get hotelCity => _hotelCity;
  String? get productType => _productType;
  String? get topupNumber => _topupNumber;
  String? get countryTopup => _countryTopup;
  String? get cart => _cart;
  num? get productAmount => _productAmount;
  num? get vat => _vat;
  num? get discountAmount => _discountAmount;
  num? get convenienceFee => _convenienceFee;
  String? get valueA => _valueA;
  String? get valueB => _valueB;
  String? get valueC => _valueC;
  String? get valueD => _valueD;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['store_id'] = _storeId;
    map['store_passwd'] = _storePasswd;
    map['total_amount'] = _totalAmount;
    map['currency'] = _currency;
    map['tran_id'] = _tranId;
    map['success_url'] = _successUrl;
    map['fail_url'] = _failUrl;
    map['cancel_url'] = _cancelUrl;
    map['ipn_url'] = _ipnUrl;
    map['multi_card_name'] = _multiCardName;
    map['allowed_bin'] = _allowedBin;
    map['emi_option'] = _emiOption;
    map['emi_max_inst_option'] = _emiMaxInstOption;
    map['emi_selected_inst'] = _emiSelectedInst;
    map['emi_allow_only'] = _emiAllowOnly;
    map['cus_name'] = _cusName;
    map['cus_email'] = _cusEmail;
    map['cus_add1'] = _cusAdd1;
    map['cus_add2'] = _cusAdd2;
    map['cus_city'] = _cusCity;
    map['cus_state'] = _cusState;
    map['cus_postcode'] = _cusPostcode;
    map['cus_country'] = _cusCountry;
    map['cus_phone'] = _cusPhone;
    map['cus_fax'] = _cusFax;
    map['shipping_method'] = _shippingMethod;
    map['num_of_item'] = _numOfItem;
    map['ship_name'] = _shipName;
    map['ship_add1'] = _shipAdd1;
    map['ship_add2'] = _shipAdd2;
    map['ship_city'] = _shipCity;
    map['ship_state'] = _shipState;
    map['ship_postcode'] = _shipPostcode;
    map['ship_country'] = _shipCountry;
    map['product_name'] = _productName;
    map['product_category'] = _productCategory;
    map['product_profile'] = _productProfile;
    map['hours_till_departure'] = _hoursTillDeparture;
    map['flight_type'] = _flightType;
    map['pnr'] = _pnr;
    map['journey_from_to'] = _journeyFromTo;
    map['third_party_booking'] = _thirdPartyBooking;
    map['hotel_name'] = _hotelName;
    map['length_of_stay'] = _lengthOfStay;
    map['check_in_time'] = _checkInTime;
    map['hotel_city'] = _hotelCity;
    map['product_type'] = _productType;
    map['topup_number'] = _topupNumber;
    map['country_topup'] = _countryTopup;
    map['cart'] = _cart;
    map['product_amount'] = _productAmount;
    map['vat'] = _vat;
    map['discount_amount'] = _discountAmount;
    map['convenience_fee'] = _convenienceFee;
    map['value_a'] = _valueA;
    map['value_b'] = _valueB;
    map['value_c'] = _valueC;
    map['value_d'] = _valueD;
    return map;
  }

}