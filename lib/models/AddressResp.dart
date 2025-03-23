import 'dart:convert';
/// isSuccess : true
/// statusCode : 200
/// data : [{"id":"85a17192-8a75-4ba8-6d83-08db3f220b69","name":"Bangladesh","charge":200}]
/// errors : ["",""]

AddressResp addressRespFromJson(String str) => AddressResp.fromJson(json.decode(str));
String addressRespToJson(AddressResp data) => json.encode(data.toJson());
class AddressResp {
  AddressResp({
      bool? isSuccess, 
      num? statusCode, 
      List<AddressItem>? data,
      List<String>? errors,}){
    _isSuccess = isSuccess;
    _statusCode = statusCode;
    _data = data;
    _errors = errors;
}

  AddressResp.fromJson(dynamic json) {
    _isSuccess = json['isSuccess'];
    _statusCode = json['statusCode'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(AddressItem.fromJson(v));
      });
    }
    _errors = json['errors'] != null ? json['errors'].cast<String>() : [];
  }
  bool? _isSuccess;
  num? _statusCode;
  List<AddressItem>? _data;
  List<String>? _errors;
AddressResp copyWith({  bool? isSuccess,
  num? statusCode,
  List<AddressItem>? data,
  List<String>? errors,
}) => AddressResp(  isSuccess: isSuccess ?? _isSuccess,
  statusCode: statusCode ?? _statusCode,
  data: data ?? _data,
  errors: errors ?? _errors,
);
  bool? get isSuccess => _isSuccess;
  num? get statusCode => _statusCode;
  List<AddressItem>? get data => _data;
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

/// id : "85a17192-8a75-4ba8-6d83-08db3f220b69"
/// name : "Bangladesh"
/// charge : 200

AddressItem dataFromJson(String str) => AddressItem.fromJson(json.decode(str));
String dataToJson(AddressItem data) => json.encode(data.toJson());
class AddressItem {
  AddressItem({
      String? id, 
      String? name, 
      num? charge,}){
    _id = id;
    _name = name;
    _charge = charge;
}

  AddressItem.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _charge = json['charge'];
  }
  String? _id;
  String? _name;
  num? _charge;
  AddressItem copyWith({  String? id,
  String? name,
  num? charge,
}) => AddressItem(  id: id ?? _id,
  name: name ?? _name,
  charge: charge ?? _charge,
);
  String? get id => _id;
  String? get name => _name;
  num? get charge => _charge;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['charge'] = _charge;
    return map;
  }

}