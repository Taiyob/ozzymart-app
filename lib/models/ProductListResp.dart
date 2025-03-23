import 'dart:convert';
/// isSuccess : true
/// statusCode : 200
/// data : {"from":1,"index":1,"size":1,"count":12,"pages":2,"items":[{"id":"7daf9b3d-063f-410d-632a-08da8b309e7c","productName":" Tok Doi  ( White 500ml )","image":"https://api.ozzymart.com.au/uploads/productImage/jye3umroqt2.png","price":90.00,"slug":"Dairy Aarong Dairy  Tok Doi  White 500ml","category":"Dairy"},{"id":"e42d96f0-77de-4ef0-6a07-08da8b309e7c","productName":"Butter ( White 250ml )","image":"https://api.ozzymart.com.au/uploads/productImage/300mbmpjsqm.png","price":150.00,"slug":"Dairy Aarong Dairy Butter White 250ml","category":"Dairy"},{"id":"92d6ff12-e33c-49d8-5ac6-08da8b22969f","productName":"Casual Shirt ( Ash Large 80Gsm )","image":"https://api.ozzymart.com.au/uploads/productImage/spf1a2hhmo0.png","price":1499.00,"slug":"Men's Fashion Cat's Eye Casual Shirt Ash Large 80Gsm","category":"Men's Fashion"},{"id":"64dd6aad-1a27-4a5a-bf75-08da8a5d083e","productName":"Chashi Chinigura Rice ( 1kg 1 Liter\t )","image":"https://api.ozzymart.com.au/uploads/productImage/pwlrtrzn33z.png","price":130.00,"slug":"Consumer-Radhuni ChiniGura Chai-Chashi Chinigura Rice-White-1kg-1 Liter\t","category":"Consumer"},{"id":"cf117b6e-d0ba-440d-f2a4-08da8a86a5a3","productName":"Coca Cola ( Red 600ml )","image":"https://api.ozzymart.com.au/uploads/productImage/fjjp1oz1v4u.png","price":40.00,"slug":"Soft Drinks Coca-Cola Coca Cola Red 600ml","category":"Soft Drinks"},{"id":"ae761a28-21fc-434a-5ca6-08da8b22969f","productName":"Formal Shirt ( Ash Extra extra Large 80Gsm )","image":"https://api.ozzymart.com.au/uploads/productImage/iv3k5llslij.png","price":50.00,"slug":"Men's Fashion Cat's Eye Formal Shirt Ash Extra extra Large 80Gsm","category":"Men's Fashion"},{"id":"92b37ef4-f453-4d15-d484-08da8b2c51e8","productName":"Full Cream Pasteurized Liquid Milk  ( White 1 Liter\t )","image":"https://api.ozzymart.com.au/uploads/productImage/k2rrpr3rwl1.png","price":120.00,"slug":"Dairy Pran Dairy Full Cream Pasteurized Liquid Milk  White 1 Liter\t","category":"Dairy"},{"id":"ee06c9c5-75ea-4940-6bf9-08da8b309e7c","productName":"Ghee ( Yellow 250ml )","image":"https://api.ozzymart.com.au/uploads/productImage/4gywue43uak.png","price":400.00,"slug":"Dairy Aarong Dairy Ghee Yellow 250ml","category":"Dairy"},{"id":"c06078b3-d8d3-4d78-b8f2-08da73b6ec36","productName":"JeansPant ( )","image":"https://api.ozzymart.com.au/uploads/productImage/px4kgk0lrya.png","price":2000.00,"slug":"Garments\t-Square Fashions Limited-JeansPant","category":"Garments\t"},{"id":"d671f6a6-1a77-4a89-d492-08da73c0b8f1","productName":"Mango  ( Green )","image":"https://api.ozzymart.com.au/uploads/productImage/khy5mf2hkzo.png","price":100.00,"slug":"food-PRAN Foods Ltd.-Mango -Green-2Kg-Extra large","category":"food"}],"hasPrevious":false,"hasNext":true}
/// errors : [""]

ProductListResp productListRespFromJson(String str) => ProductListResp.fromJson(json.decode(str));
String productListRespToJson(ProductListResp data) => json.encode(data.toJson());
class ProductListResp {
  ProductListResp({
      bool? isSuccess, 
      num? statusCode, 
      Data? data, 
      List<String>? errors,}){
    _isSuccess = isSuccess;
    _statusCode = statusCode;
    _data = data;
    _errors = errors;
}

  ProductListResp.fromJson(dynamic json) {
    _isSuccess = json['isSuccess'];
    _statusCode = json['statusCode'];
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
    _errors = json['errors'] != null ? json['errors'].cast<String>() : [];
  }
  bool? _isSuccess;
  num? _statusCode;
  Data? _data;
  List<String>? _errors;
ProductListResp copyWith({  bool? isSuccess,
  num? statusCode,
  Data? data,
  List<String>? errors,
}) => ProductListResp(  isSuccess: isSuccess ?? _isSuccess,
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

/// from : 1
/// index : 1
/// size : 1
/// count : 12
/// pages : 2
/// items : [{"id":"7daf9b3d-063f-410d-632a-08da8b309e7c","productName":" Tok Doi  ( White 500ml )","image":"https://api.ozzymart.com.au/uploads/productImage/jye3umroqt2.png","price":90.00,"slug":"Dairy Aarong Dairy  Tok Doi  White 500ml","category":"Dairy"},{"id":"e42d96f0-77de-4ef0-6a07-08da8b309e7c","productName":"Butter ( White 250ml )","image":"https://api.ozzymart.com.au/uploads/productImage/300mbmpjsqm.png","price":150.00,"slug":"Dairy Aarong Dairy Butter White 250ml","category":"Dairy"},{"id":"92d6ff12-e33c-49d8-5ac6-08da8b22969f","productName":"Casual Shirt ( Ash Large 80Gsm )","image":"https://api.ozzymart.com.au/uploads/productImage/spf1a2hhmo0.png","price":1499.00,"slug":"Men's Fashion Cat's Eye Casual Shirt Ash Large 80Gsm","category":"Men's Fashion"},{"id":"64dd6aad-1a27-4a5a-bf75-08da8a5d083e","productName":"Chashi Chinigura Rice ( 1kg 1 Liter\t )","image":"https://api.ozzymart.com.au/uploads/productImage/pwlrtrzn33z.png","price":130.00,"slug":"Consumer-Radhuni ChiniGura Chai-Chashi Chinigura Rice-White-1kg-1 Liter\t","category":"Consumer"},{"id":"cf117b6e-d0ba-440d-f2a4-08da8a86a5a3","productName":"Coca Cola ( Red 600ml )","image":"https://api.ozzymart.com.au/uploads/productImage/fjjp1oz1v4u.png","price":40.00,"slug":"Soft Drinks Coca-Cola Coca Cola Red 600ml","category":"Soft Drinks"},{"id":"ae761a28-21fc-434a-5ca6-08da8b22969f","productName":"Formal Shirt ( Ash Extra extra Large 80Gsm )","image":"https://api.ozzymart.com.au/uploads/productImage/iv3k5llslij.png","price":50.00,"slug":"Men's Fashion Cat's Eye Formal Shirt Ash Extra extra Large 80Gsm","category":"Men's Fashion"},{"id":"92b37ef4-f453-4d15-d484-08da8b2c51e8","productName":"Full Cream Pasteurized Liquid Milk  ( White 1 Liter\t )","image":"https://api.ozzymart.com.au/uploads/productImage/k2rrpr3rwl1.png","price":120.00,"slug":"Dairy Pran Dairy Full Cream Pasteurized Liquid Milk  White 1 Liter\t","category":"Dairy"},{"id":"ee06c9c5-75ea-4940-6bf9-08da8b309e7c","productName":"Ghee ( Yellow 250ml )","image":"https://api.ozzymart.com.au/uploads/productImage/4gywue43uak.png","price":400.00,"slug":"Dairy Aarong Dairy Ghee Yellow 250ml","category":"Dairy"},{"id":"c06078b3-d8d3-4d78-b8f2-08da73b6ec36","productName":"JeansPant ( )","image":"https://api.ozzymart.com.au/uploads/productImage/px4kgk0lrya.png","price":2000.00,"slug":"Garments\t-Square Fashions Limited-JeansPant","category":"Garments\t"},{"id":"d671f6a6-1a77-4a89-d492-08da73c0b8f1","productName":"Mango  ( Green )","image":"https://api.ozzymart.com.au/uploads/productImage/khy5mf2hkzo.png","price":100.00,"slug":"food-PRAN Foods Ltd.-Mango -Green-2Kg-Extra large","category":"food"}]
/// hasPrevious : false
/// hasNext : true

Data dataFromJson(String str) => Data.fromJson(json.decode(str));
String dataToJson(Data data) => json.encode(data.toJson());
class Data {
  Data({
      num? from, 
      num? index, 
      num? size, 
      num? count, 
      num? pages, 
      List<Items>? items, 
      bool? hasPrevious, 
      bool? hasNext,}){
    _from = from;
    _index = index;
    _size = size;
    _count = count;
    _pages = pages;
    _items = items;
    _hasPrevious = hasPrevious;
    _hasNext = hasNext;
}

  Data.fromJson(dynamic json) {
    _from = json['from'];
    _index = json['index'];
    _size = json['size'];
    _count = json['count'];
    _pages = json['pages'];
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(Items.fromJson(v));
      });
    }
    _hasPrevious = json['hasPrevious'];
    _hasNext = json['hasNext'];
  }
  num? _from;
  num? _index;
  num? _size;
  num? _count;
  num? _pages;
  List<Items>? _items;
  bool? _hasPrevious;
  bool? _hasNext;
Data copyWith({  num? from,
  num? index,
  num? size,
  num? count,
  num? pages,
  List<Items>? items,
  bool? hasPrevious,
  bool? hasNext,
}) => Data(  from: from ?? _from,
  index: index ?? _index,
  size: size ?? _size,
  count: count ?? _count,
  pages: pages ?? _pages,
  items: items ?? _items,
  hasPrevious: hasPrevious ?? _hasPrevious,
  hasNext: hasNext ?? _hasNext,
);
  num? get from => _from;
  num? get index => _index;
  num? get size => _size;
  num? get count => _count;
  num? get pages => _pages;
  List<Items>? get items => _items;
  bool? get hasPrevious => _hasPrevious;
  bool? get hasNext => _hasNext;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['from'] = _from;
    map['index'] = _index;
    map['size'] = _size;
    map['count'] = _count;
    map['pages'] = _pages;
    if (_items != null) {
      map['items'] = _items?.map((v) => v.toJson()).toList();
    }
    map['hasPrevious'] = _hasPrevious;
    map['hasNext'] = _hasNext;
    return map;
  }

}

/// id : "7daf9b3d-063f-410d-632a-08da8b309e7c"
/// productName : " Tok Doi  ( White 500ml )"
/// image : "https://api.ozzymart.com.au/uploads/productImage/jye3umroqt2.png"
/// price : 90.00
/// slug : "Dairy Aarong Dairy  Tok Doi  White 500ml"
/// category : "Dairy"

Items itemsFromJson(String str) => Items.fromJson(json.decode(str));
String itemsToJson(Items data) => json.encode(data.toJson());
class Items {
  Items({
      String? id, 
      String? productName, 
      String? image, 
      num? price, 
      String? slug, 
      String? category,}){
    _id = id;
    _productName = productName;
    _image = image;
    _price = price;
    _slug = slug;
    _category = category;
}

  Items.fromJson(dynamic json) {
    _id = json['id'];
    _productName = json['productName'];
    _image = json['image'];
    _price = json['price'];
    _slug = json['slug'];
    _category = json['category'];
  }
  String? _id;
  String? _productName;
  String? _image;
  num? _price;
  String? _slug;
  String? _category;
Items copyWith({  String? id,
  String? productName,
  String? image,
  num? price,
  String? slug,
  String? category,
}) => Items(  id: id ?? _id,
  productName: productName ?? _productName,
  image: image ?? _image,
  price: price ?? _price,
  slug: slug ?? _slug,
  category: category ?? _category,
);
  String? get id => _id;
  String? get productName => _productName;
  String? get image => _image;
  num? get price => _price;
  String? get slug => _slug;
  String? get category => _category;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['productName'] = _productName;
    map['image'] = _image;
    map['price'] = _price;
    map['slug'] = _slug;
    map['category'] = _category;
    return map;
  }

}