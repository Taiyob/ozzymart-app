import 'dart:convert';
/// isSuccess : true
/// statusCode : 200
/// data : {"userId":"a4dbdf86-8b3a-4858-0894-08db18127ef5","firstName":"rahat","lastName":"shvo","email":"rahatshovo.dev@gmail.com","dateOfBirth":"2023-07-09T20:02:31.94","gender":3,"subscribedNewsletter":true,"phone":"01712166516","cartItems":[{"id":"cbbc780e-cab1-4cda-ea1e-08db771aea9d","productCombinationId":"df9ba69a-7f92-4ea9-8458-08dacba929ee","productName":"Bagamot","image":"https://api.ozzymart.com.au/uploads/imageGallery/zfsyla4rplr.png","price":500.0,"quantity":5},{"id":"2f3e4d4c-4fb8-4668-c827-08db77391550","productCombinationId":"8d2b8e81-f96d-413c-849f-08dacba929ee","productName":"Bagamot","image":"https://api.ozzymart.com.au/uploads/imageGallery/omt0kfng2pq.png","price":300.0,"quantity":1}]}
/// errors : [""]

CartListItems cartListItemsFromJson(String str) => CartListItems.fromJson(json.decode(str));
String cartListItemsToJson(CartListItems data) => json.encode(data.toJson());
class CartListItems {
  CartListItems({
      bool? isSuccess, 
      num? statusCode, 
      Data? data, 
      List<String>? errors,}){
    _isSuccess = isSuccess;
    _statusCode = statusCode;
    _data = data;
    _errors = errors;
}

  CartListItems.fromJson(dynamic json) {
    _isSuccess = json['isSuccess'];
    _statusCode = json['statusCode'];
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
    _errors = json['errors'] != null ? json['errors'].cast<String>() : [];
  }
  bool? _isSuccess;
  num? _statusCode;
  Data? _data;
  List<String>? _errors;
CartListItems copyWith({  bool? isSuccess,
  num? statusCode,
  Data? data,
  List<String>? errors,
}) => CartListItems(  isSuccess: isSuccess ?? _isSuccess,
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

/// userId : "a4dbdf86-8b3a-4858-0894-08db18127ef5"
/// firstName : "rahat"
/// lastName : "shvo"
/// email : "rahatshovo.dev@gmail.com"
/// dateOfBirth : "2023-07-09T20:02:31.94"
/// gender : 3
/// subscribedNewsletter : true
/// phone : "01712166516"
/// cartItems : [{"id":"cbbc780e-cab1-4cda-ea1e-08db771aea9d","productCombinationId":"df9ba69a-7f92-4ea9-8458-08dacba929ee","productName":"Bagamot","image":"https://api.ozzymart.com.au/uploads/imageGallery/zfsyla4rplr.png","price":500.0,"quantity":5},{"id":"2f3e4d4c-4fb8-4668-c827-08db77391550","productCombinationId":"8d2b8e81-f96d-413c-849f-08dacba929ee","productName":"Bagamot","image":"https://api.ozzymart.com.au/uploads/imageGallery/omt0kfng2pq.png","price":300.0,"quantity":1}]

Data dataFromJson(String str) => Data.fromJson(json.decode(str));
String dataToJson(Data data) => json.encode(data.toJson());
class Data {
  Data({
      String? userId, 
      String? firstName, 
      String? lastName, 
      String? email, 
      String? dateOfBirth, 
      num? gender, 
      bool? subscribedNewsletter, 
      String? phone, 
      List<CartItems>? cartItems,}){
    _userId = userId;
    _firstName = firstName;
    _lastName = lastName;
    _email = email;
    _dateOfBirth = dateOfBirth;
    _gender = gender;
    _subscribedNewsletter = subscribedNewsletter;
    _phone = phone;
    _cartItems = cartItems;
}

  Data.fromJson(dynamic json) {
    _userId = json['userId'];
    _firstName = json['firstName'];
    _lastName = json['lastName'];
    _email = json['email'];
    _dateOfBirth = json['dateOfBirth'];
    _gender = json['gender'];
    _subscribedNewsletter = json['subscribedNewsletter'];
    _phone = json['phone'];
    if (json['cartItems'] != null) {
      _cartItems = [];
      json['cartItems'].forEach((v) {
        _cartItems?.add(CartItems.fromJson(v));
      });
    }
  }
  String? _userId;
  String? _firstName;
  String? _lastName;
  String? _email;
  String? _dateOfBirth;
  num? _gender;
  bool? _subscribedNewsletter;
  String? _phone;
  List<CartItems>? _cartItems;
Data copyWith({  String? userId,
  String? firstName,
  String? lastName,
  String? email,
  String? dateOfBirth,
  num? gender,
  bool? subscribedNewsletter,
  String? phone,
  List<CartItems>? cartItems,
}) => Data(  userId: userId ?? _userId,
  firstName: firstName ?? _firstName,
  lastName: lastName ?? _lastName,
  email: email ?? _email,
  dateOfBirth: dateOfBirth ?? _dateOfBirth,
  gender: gender ?? _gender,
  subscribedNewsletter: subscribedNewsletter ?? _subscribedNewsletter,
  phone: phone ?? _phone,
  cartItems: cartItems ?? _cartItems,
);
  String? get userId => _userId;
  String? get firstName => _firstName;
  String? get lastName => _lastName;
  String? get email => _email;
  String? get dateOfBirth => _dateOfBirth;
  num? get gender => _gender;
  bool? get subscribedNewsletter => _subscribedNewsletter;
  String? get phone => _phone;
  List<CartItems>? get cartItems => _cartItems;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['userId'] = _userId;
    map['firstName'] = _firstName;
    map['lastName'] = _lastName;
    map['email'] = _email;
    map['dateOfBirth'] = _dateOfBirth;
    map['gender'] = _gender;
    map['subscribedNewsletter'] = _subscribedNewsletter;
    map['phone'] = _phone;
    if (_cartItems != null) {
      map['cartItems'] = _cartItems?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : "cbbc780e-cab1-4cda-ea1e-08db771aea9d"
/// productCombinationId : "df9ba69a-7f92-4ea9-8458-08dacba929ee"
/// productName : "Bagamot"
/// image : "https://api.ozzymart.com.au/uploads/imageGallery/zfsyla4rplr.png"
/// price : 500.0
/// quantity : 5

CartItems cartItemsFromJson(String str) => CartItems.fromJson(json.decode(str));
String cartItemsToJson(CartItems data) => json.encode(data.toJson());
class CartItems {
  CartItems({
      String? id, 
      String? productCombinationId, 
      String? productName, 
      String? image, 
      num? price, 
      num? quantity,}){
    _id = id;
    _productCombinationId = productCombinationId;
    _productName = productName;
    _image = image;
    _price = price;
    _quantity = quantity;
}

  CartItems.fromJson(dynamic json) {
    _id = json['id'];
    _productCombinationId = json['productCombinationId'];
    _productName = json['productName'];
    _image = json['image'];
    _price = json['price'];
    _quantity = json['quantity'];
  }
  String? _id;
  String? _productCombinationId;
  String? _productName;
  String? _image;
  num? _price;
  num? _quantity;
CartItems copyWith({  String? id,
  String? productCombinationId,
  String? productName,
  String? image,
  num? price,
  num? quantity,
}) => CartItems(  id: id ?? _id,
  productCombinationId: productCombinationId ?? _productCombinationId,
  productName: productName ?? _productName,
  image: image ?? _image,
  price: price ?? _price,
  quantity: quantity ?? _quantity,
);
  String? get id => _id;
  String? get productCombinationId => _productCombinationId;
  String? get productName => _productName;
  String? get image => _image;
  num? get price => _price;
  num? get quantity => _quantity;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['productCombinationId'] = _productCombinationId;
    map['productName'] = _productName;
    map['image'] = _image;
    map['price'] = _price;
    map['quantity'] = _quantity;
    return map;
  }

}