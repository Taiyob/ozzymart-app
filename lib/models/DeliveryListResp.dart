import 'dart:convert';
/// isSuccess : true
/// statusCode : 200
/// data : [{"id":"37296e9e-1b82-41ec-0e9b-08dacada4cff","country":"Bangladesh","city":"Dhaka","zipcode":"3355","addressLine1":"House # 184 (9th Floor), Senpara parbata, Begum Rokeya Sarani","addressLine2":"Mirpur-10, Dhaka, Bangladesh, Dhaka 1216","state":"Dhaka","addressType":1,"userId":"fcc42aa6-97f8-4164-0e99-08dacada4cff","mobileNumber1":"01712166516","mobileNumber2":""},{"id":"ba810a04-b9d8-4994-0d21-08dada96635f","country":"Bangladesh","city":"Dhaka","zipcode":"3456","addressLine1":"Mirpur","addressLine2":"Mirpur","state":"Dhaka","addressType":2,"userId":"fcc42aa6-97f8-4164-0e99-08dacada4cff","mobileNumber1":"01712166516","mobileNumber2":""}]
/// errors : [""]

DeliveryListResp deliveryListRespFromJson(String str) => DeliveryListResp.fromJson(json.decode(str));
String deliveryListRespToJson(DeliveryListResp data) => json.encode(data.toJson());
class DeliveryListResp {
  DeliveryListResp({
      bool? isSuccess, 
      num? statusCode, 
      List<DeliveryAddressItem>? data,
      List<String>? errors,}){
    _isSuccess = isSuccess;
    _statusCode = statusCode;
    _data = data;
    _errors = errors;
}

  DeliveryListResp.fromJson(dynamic json) {
    _isSuccess = json['isSuccess'];
    _statusCode = json['statusCode'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(DeliveryAddressItem.fromJson(v));
      });
    }
    _errors = json['errors'] != null ? json['errors'].cast<String>() : [];
  }
  bool? _isSuccess;
  num? _statusCode;
  List<DeliveryAddressItem>? _data;
  List<String>? _errors;
DeliveryListResp copyWith({  bool? isSuccess,
  num? statusCode,
  List<DeliveryAddressItem>? data,
  List<String>? errors,
}) => DeliveryListResp(  isSuccess: isSuccess ?? _isSuccess,
  statusCode: statusCode ?? _statusCode,
  data: data ?? _data,
  errors: errors ?? _errors,
);
  bool? get isSuccess => _isSuccess;
  num? get statusCode => _statusCode;
  List<DeliveryAddressItem>? get data => _data;
  List<String>? get errors => _errors;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['isSuccess'] = _isSuccess;
    map['statusCode'] = _statusCode;
    if (_data != null) {
      map['data'] = _data?.map((v) => v.toJson()).toList();
    }
    map['errors'] = _errors;
    return map;
  }

}

/// id : "37296e9e-1b82-41ec-0e9b-08dacada4cff"
/// country : "Bangladesh"
/// city : "Dhaka"
/// zipcode : "3355"
/// addressLine1 : "House # 184 (9th Floor), Senpara parbata, Begum Rokeya Sarani"
/// addressLine2 : "Mirpur-10, Dhaka, Bangladesh, Dhaka 1216"
/// state : "Dhaka"
/// addressType : 1
/// userId : "fcc42aa6-97f8-4164-0e99-08dacada4cff"
/// mobileNumber1 : "01712166516"
/// mobileNumber2 : ""

/// id : "0f0c6c9c-cc4a-4c8a-2751-08db808339d5"
/// countryId : "85a17192-8a75-4ba8-6d83-08db3f220b69"
/// country : "Bangladesh"
/// divisionId : "c31b497b-e329-4bb8-1053-08db3ff35b6a"
/// division : "Dhaka"
/// districtId : "c1a28f81-e39d-4a50-238e-08db488d5df6"
/// district : "Dhaka"
/// policeStationId : "76fc4475-1e9c-4753-9ebe-05f6932d7cca"
/// policeStation : "Dakshinkhan"
/// postOffice : "Rafayetpur"
/// zipcode : 1233
/// addressLine : "ddddddddddd"
/// addressType : 1

DeliveryAddressItem deliveryAddressItemFromJson(String str) => DeliveryAddressItem.fromJson(json.decode(str));
String deliveryAddressItemToJson(DeliveryAddressItem data) => json.encode(data.toJson());
class DeliveryAddressItem {
  DeliveryAddressItem({
    String? id,
    String? countryId,
    String? country,
    String? divisionId,
    String? division,
    String? districtId,
    String? district,
    String? policeStationId,
    String? policeStation,
    String? postOffice,
    num? zipcode,
    String? addressLine,
    num? addressType,}){
    _id = id;
    _countryId = countryId;
    _country = country;
    _divisionId = divisionId;
    _division = division;
    _districtId = districtId;
    _district = district;
    _policeStationId = policeStationId;
    _policeStation = policeStation;
    _postOffice = postOffice;
    _zipcode = zipcode;
    _addressLine = addressLine;
    _addressType = addressType;
  }

  DeliveryAddressItem.fromJson(dynamic json) {
    _id = json['id'];
    _countryId = json['countryId'];
    _country = json['country'];
    _divisionId = json['divisionId'];
    _division = json['division'];
    _districtId = json['districtId'];
    _district = json['district'];
    _policeStationId = json['policeStationId'];
    _policeStation = json['policeStation'];
    _postOffice = json['postOffice'];
    _zipcode = json['zipcode'];
    _addressLine = json['addressLine'];
    _addressType = json['addressType'];
  }
  String? _id;
  String? _countryId;
  String? _country;
  String? _divisionId;
  String? _division;
  String? _districtId;
  String? _district;
  String? _policeStationId;
  String? _policeStation;
  String? _postOffice;
  num? _zipcode;
  String? _addressLine;
  num? _addressType;
  DeliveryAddressItem copyWith({  String? id,
    String? countryId,
    String? country,
    String? divisionId,
    String? division,
    String? districtId,
    String? district,
    String? policeStationId,
    String? policeStation,
    String? postOffice,
    num? zipcode,
    String? addressLine,
    num? addressType,
  }) => DeliveryAddressItem(  id: id ?? _id,
    countryId: countryId ?? _countryId,
    country: country ?? _country,
    divisionId: divisionId ?? _divisionId,
    division: division ?? _division,
    districtId: districtId ?? _districtId,
    district: district ?? _district,
    policeStationId: policeStationId ?? _policeStationId,
    policeStation: policeStation ?? _policeStation,
    postOffice: postOffice ?? _postOffice,
    zipcode: zipcode ?? _zipcode,
    addressLine: addressLine ?? _addressLine,
    addressType: addressType ?? _addressType,
  );
  String? get id => _id;
  String? get countryId => _countryId;
  String? get country => _country;
  String? get divisionId => _divisionId;
  String? get division => _division;
  String? get districtId => _districtId;
  String? get district => _district;
  String? get policeStationId => _policeStationId;
  String? get policeStation => _policeStation;
  String? get postOffice => _postOffice;
  num? get zipcode => _zipcode;
  String? get addressLine => _addressLine;
  num? get addressType => _addressType;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['countryId'] = _countryId;
    map['country'] = _country;
    map['divisionId'] = _divisionId;
    map['division'] = _division;
    map['districtId'] = _districtId;
    map['district'] = _district;
    map['policeStationId'] = _policeStationId;
    map['policeStation'] = _policeStation;
    map['postOffice'] = _postOffice;
    map['zipcode'] = _zipcode;
    map['addressLine'] = _addressLine;
    map['addressType'] = _addressType;
    return map;
  }

}