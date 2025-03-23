import 'dart:convert';
/// isSuccess : true
/// statusCode : 200
/// data : {"orderId":"76528777-1fa2-46c8-0ed3-08dacada4cff","estimatedDeliveryTime":"Monday, January 8, 0001","shippedByName":"Jack","shippedByPhone":"+017777333","orderStatus":9,"trackingNumber":"ODT638045339192567044","orderNumber":"OD638045339192567064","products":[{"productName":"Soft Drinks Pran Drinko 500 ml","image":"https://api.ozzymart.com.au/uploads/imageGallery/aupbn5tjihj.png","price":40}]}
/// errors : [""]

PreviousOrderDetails previousOrderDetailsFromJson(String str) => PreviousOrderDetails.fromJson(json.decode(str));
String previousOrderDetailsToJson(PreviousOrderDetails data) => json.encode(data.toJson());
class PreviousOrderDetails {
  PreviousOrderDetails({
      bool? isSuccess, 
      num? statusCode, 
      Data? data, 
      List<String>? errors,}){
    _isSuccess = isSuccess;
    _statusCode = statusCode;
    _data = data;
    _errors = errors;
}

  PreviousOrderDetails.fromJson(dynamic json) {
    _isSuccess = json['isSuccess'];
    _statusCode = json['statusCode'];
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
    _errors = json['errors'] != null ? json['errors'].cast<String>() : [];
  }
  bool? _isSuccess;
  num? _statusCode;
  Data? _data;
  List<String>? _errors;
PreviousOrderDetails copyWith({  bool? isSuccess,
  num? statusCode,
  Data? data,
  List<String>? errors,
}) => PreviousOrderDetails(  isSuccess: isSuccess ?? _isSuccess,
  statusCode: statusCode ?? _statusCode,
  data: data ?? _data,
  errors: errors ?? _errors,
);
  bool? get isSuccess => _isSuccess;
  num? get statusCode => _statusCode;
  Data? get data => _data;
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

/// orderId : "76528777-1fa2-46c8-0ed3-08dacada4cff"
/// estimatedDeliveryTime : "Monday, January 8, 0001"
/// shippedByName : "Jack"
/// shippedByPhone : "+017777333"
/// orderStatus : 9
/// trackingNumber : "ODT638045339192567044"
/// orderNumber : "OD638045339192567064"
/// products : [{"productName":"Soft Drinks Pran Drinko 500 ml","image":"https://api.ozzymart.com.au/uploads/imageGallery/aupbn5tjihj.png","price":40}]

Data dataFromJson(String str) => Data.fromJson(json.decode(str));
String dataToJson(Data data) => json.encode(data.toJson());
class Data {
  Data({
      String? orderId, 
      String? estimatedDeliveryTime, 
      String? shippedByName, 
      String? shippedByPhone, 
      num? orderStatus, 
      String? trackingNumber, 
      String? orderNumber, 
      List<Products>? products,}){
    _orderId = orderId;
    _estimatedDeliveryTime = estimatedDeliveryTime;
    _shippedByName = shippedByName;
    _shippedByPhone = shippedByPhone;
    _orderStatus = orderStatus;
    _trackingNumber = trackingNumber;
    _orderNumber = orderNumber;
    _products = products;
}

  Data.fromJson(dynamic json) {
    _orderId = json['orderId'];
    _estimatedDeliveryTime = json['estimatedDeliveryTime'];
    _shippedByName = json['shippedByName'];
    _shippedByPhone = json['shippedByPhone'];
    _orderStatus = json['orderStatus'];
    _trackingNumber = json['trackingNumber'];
    _orderNumber = json['orderNumber'];
    if (json['products'] != null) {
      _products = [];
      json['products'].forEach((v) {
        _products?.add(Products.fromJson(v));
      });
    }
  }
  String? _orderId;
  String? _estimatedDeliveryTime;
  String? _shippedByName;
  String? _shippedByPhone;
  num? _orderStatus;
  String? _trackingNumber;
  String? _orderNumber;
  List<Products>? _products;
Data copyWith({  String? orderId,
  String? estimatedDeliveryTime,
  String? shippedByName,
  String? shippedByPhone,
  num? orderStatus,
  String? trackingNumber,
  String? orderNumber,
  List<Products>? products,
}) => Data(  orderId: orderId ?? _orderId,
  estimatedDeliveryTime: estimatedDeliveryTime ?? _estimatedDeliveryTime,
  shippedByName: shippedByName ?? _shippedByName,
  shippedByPhone: shippedByPhone ?? _shippedByPhone,
  orderStatus: orderStatus ?? _orderStatus,
  trackingNumber: trackingNumber ?? _trackingNumber,
  orderNumber: orderNumber ?? _orderNumber,
  products: products ?? _products,
);
  String? get orderId => _orderId;
  String? get estimatedDeliveryTime => _estimatedDeliveryTime;
  String? get shippedByName => _shippedByName;
  String? get shippedByPhone => _shippedByPhone;
  num? get orderStatus => _orderStatus;
  String? get trackingNumber => _trackingNumber;
  String? get orderNumber => _orderNumber;
  List<Products>? get products => _products;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['orderId'] = _orderId;
    map['estimatedDeliveryTime'] = _estimatedDeliveryTime;
    map['shippedByName'] = _shippedByName;
    map['shippedByPhone'] = _shippedByPhone;
    map['orderStatus'] = _orderStatus;
    map['trackingNumber'] = _trackingNumber;
    map['orderNumber'] = _orderNumber;
    if (_products != null) {
      map['products'] = _products?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// productName : "Soft Drinks Pran Drinko 500 ml"
/// image : "https://api.ozzymart.com.au/uploads/imageGallery/aupbn5tjihj.png"
/// price : 40

Products productsFromJson(String str) => Products.fromJson(json.decode(str));
String productsToJson(Products data) => json.encode(data.toJson());
class Products {
  Products({
      String? productName, 
      String? image, 
      num? price,}){
    _productName = productName;
    _image = image;
    _price = price;
}

  Products.fromJson(dynamic json) {
    _productName = json['productName'];
    _image = json['image'];
    _price = json['price'];
  }
  String? _productName;
  String? _image;
  num? _price;
Products copyWith({  String? productName,
  String? image,
  num? price,
}) => Products(  productName: productName ?? _productName,
  image: image ?? _image,
  price: price ?? _price,
);
  String? get productName => _productName;
  String? get image => _image;
  num? get price => _price;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['productName'] = _productName;
    map['image'] = _image;
    map['price'] = _price;
    return map;
  }

}