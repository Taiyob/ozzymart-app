import 'dart:convert';
/// isSuccess : true
/// statusCode : 200
/// data : "d2b07405-9506-4be7-bbb4-08dae4fbd986"
/// errors : [""]

CreateOrderResp createOrderRespFromJson(String str) => CreateOrderResp.fromJson(json.decode(str));
String createOrderRespToJson(CreateOrderResp data) => json.encode(data.toJson());
class CreateOrderResp {
  CreateOrderResp({
      bool? isSuccess, 
      num? statusCode, 
      String? data, 
      List<String>? errors,}){
    _isSuccess = isSuccess;
    _statusCode = statusCode;
    _data = data;
    _errors = errors;
}

  CreateOrderResp.fromJson(dynamic json) {
    _isSuccess = json['isSuccess'];
    _statusCode = json['statusCode'];
    _data = json['data'];
    _errors = json['errors'] != null ? json['errors'].cast<String>() : [];
  }
  bool? _isSuccess;
  num? _statusCode;
  String? _data;
  List<String>? _errors;
CreateOrderResp copyWith({  bool? isSuccess,
  num? statusCode,
  String? data,
  List<String>? errors,
}) => CreateOrderResp(  isSuccess: isSuccess ?? _isSuccess,
  statusCode: statusCode ?? _statusCode,
  data: data ?? _data,
  errors: errors ?? _errors,
);
  bool? get isSuccess => _isSuccess;
  num? get statusCode => _statusCode;
  String? get data => _data;
  List<String>? get errors => _errors;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['isSuccess'] = _isSuccess;
    map['statusCode'] = _statusCode;
    map['data'] = _data;
    map['errors'] = _errors;
    return map;
  }

}