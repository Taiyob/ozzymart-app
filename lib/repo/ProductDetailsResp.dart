import 'dart:convert';
/// isSuccess : true
/// statusCode : 200
/// data : {"productCombinationId":"7daf9b3d-063f-410d-632a-08da8b309e7c","productName":"Dairy Aarong Dairy  Tok Doi  White 500ml","description":"Aarong Dairy ( tok doi )","price":90.0,"averageRating":0,"availability":true,"productType":"Dairy","vendor":"Kazi Fruit","images":["https://api.ozzymart.com.au/uploads/imageGallery/jjz3jagjida.png","https://api.ozzymart.com.au/uploads/imageGallery/wu00u0jrneb.png","https://api.ozzymart.com.au/uploads/imageGallery/mbijzg5kd0v.png","https://api.ozzymart.com.au/uploads/imageGallery/c3j42js5mzz.png"]}
/// errors : ["errors"]

ProductDetailsResp productDetailsRespFromJson(String str) => ProductDetailsResp.fromJson(json.decode(str));
String productDetailsRespToJson(ProductDetailsResp data) => json.encode(data.toJson());
class ProductDetailsResp {
  ProductDetailsResp({
      bool? isSuccess, 
      num? statusCode, 
      Data? data, 
      List<String>? errors,}){
    _isSuccess = isSuccess;
    _statusCode = statusCode;
    _data = data;
    _errors = errors;
}

  ProductDetailsResp.fromJson(dynamic json) {
    _isSuccess = json['isSuccess'];
    _statusCode = json['statusCode'];
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
    _errors = json['errors'] != null ? json['errors'].cast<String>() : [];
  }
  bool? _isSuccess;
  num? _statusCode;
  Data? _data;
  List<String>? _errors;
ProductDetailsResp copyWith({  bool? isSuccess,
  num? statusCode,
  Data? data,
  List<String>? errors,
}) => ProductDetailsResp(  isSuccess: isSuccess ?? _isSuccess,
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

/// productCombinationId : "7daf9b3d-063f-410d-632a-08da8b309e7c"
/// productName : "Dairy Aarong Dairy  Tok Doi  White 500ml"
/// description : "Aarong Dairy ( tok doi )"
/// price : 90.0
/// averageRating : 0
/// availability : true
/// productType : "Dairy"
/// vendor : "Kazi Fruit"
/// images : ["https://api.ozzymart.com.au/uploads/imageGallery/jjz3jagjida.png","https://api.ozzymart.com.au/uploads/imageGallery/wu00u0jrneb.png","https://api.ozzymart.com.au/uploads/imageGallery/mbijzg5kd0v.png","https://api.ozzymart.com.au/uploads/imageGallery/c3j42js5mzz.png"]

Data dataFromJson(String str) => Data.fromJson(json.decode(str));
String dataToJson(Data data) => json.encode(data.toJson());
class Data {
  Data({
      String? productCombinationId, 
      String? productName, 
      String? description, 
      num? price, 
      num? averageRating, 
      bool? availability, 
      String? productType, 
      String? vendor, 
      List<String>? images,}){
    _productCombinationId = productCombinationId;
    _productName = productName;
    _description = description;
    _price = price;
    _averageRating = averageRating;
    _availability = availability;
    _productType = productType;
    _vendor = vendor;
    _images = images;
}

  Data.fromJson(dynamic json) {
    _productCombinationId = json['productCombinationId'];
    _productName = json['productName'];
    _description = json['description'];
    _price = json['price'];
    _averageRating = json['averageRating'];
    _availability = json['availability'];
    _productType = json['productType'];
    _vendor = json['vendor'];
    _images = json['images'] != null ? json['images'].cast<String>() : [];
  }
  String? _productCombinationId;
  String? _productName;
  String? _description;
  num? _price;
  num? _averageRating;
  bool? _availability;
  String? _productType;
  String? _vendor;
  List<String>? _images;
Data copyWith({  String? productCombinationId,
  String? productName,
  String? description,
  num? price,
  num? averageRating,
  bool? availability,
  String? productType,
  String? vendor,
  List<String>? images,
}) => Data(  productCombinationId: productCombinationId ?? _productCombinationId,
  productName: productName ?? _productName,
  description: description ?? _description,
  price: price ?? _price,
  averageRating: averageRating ?? _averageRating,
  availability: availability ?? _availability,
  productType: productType ?? _productType,
  vendor: vendor ?? _vendor,
  images: images ?? _images,
);
  String? get productCombinationId => _productCombinationId;
  String? get productName => _productName;
  String? get description => _description;
  num? get price => _price;
  num? get averageRating => _averageRating;
  bool? get availability => _availability;
  String? get productType => _productType;
  String? get vendor => _vendor;
  List<String>? get images => _images;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['productCombinationId'] = _productCombinationId;
    map['productName'] = _productName;
    map['description'] = _description;
    map['price'] = _price;
    map['averageRating'] = _averageRating;
    map['availability'] = _availability;
    map['productType'] = _productType;
    map['vendor'] = _vendor;
    map['images'] = _images;
    return map;
  }

}