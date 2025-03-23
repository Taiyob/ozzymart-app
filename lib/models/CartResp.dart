import 'dart:convert';
/// isSuccess : true
/// statusCode : 200
/// errors : [""]

CartResp cartRespFromJson(String str) => CartResp.fromJson(json.decode(str));
String cartRespToJson(CartResp data) => json.encode(data.toJson());
class CartResp {
  CartResp({
      bool? isSuccess, 
      num? statusCode, 
      List<String>? errors,}){
    _isSuccess = isSuccess;
    _statusCode = statusCode;
    _errors = errors;
}

  CartResp.fromJson(dynamic json) {
    _isSuccess = json['isSuccess'];
    _statusCode = json['statusCode'];
    _errors = json['errors'] != null ? json['errors'].cast<String>() : [];
  }
  bool? _isSuccess;
  num? _statusCode;
  List<String>? _errors;
CartResp copyWith({  bool? isSuccess,
  num? statusCode,
  List<String>? errors,
}) => CartResp(  isSuccess: isSuccess ?? _isSuccess,
  statusCode: statusCode ?? _statusCode,
  errors: errors ?? _errors,
);
  bool? get isSuccess => _isSuccess;
  num? get statusCode => _statusCode;
  List<String>? get errors => _errors;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['isSuccess'] = _isSuccess;
    map['statusCode'] = _statusCode;
    map['errors'] = _errors;
    return map;
  }

}