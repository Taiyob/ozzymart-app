import 'dart:convert';
/// data : {"isSuccess":true,"isEmailNotConfirmed":true,"token":{"expiresIn":"2022-08-22T19:29:13.718Z","accessToken":"string"}}
/// isSuccess : true
/// statusCode : 0
/// errors : ["string"]

LoginResp loginRespFromJson(String str) => LoginResp.fromJson(json.decode(str));
String loginRespToJson(LoginResp data) => json.encode(data.toJson());
class LoginResp {
  LoginResp({
      Data? data, 
      bool? isSuccess, 
      num? statusCode, 
      List<String>? errors,}){
    _data = data;
    _isSuccess = isSuccess;
    _statusCode = statusCode;
    _errors = errors;
}

  LoginResp.fromJson(dynamic json) {
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
    _isSuccess = json['isSuccess'];
    _statusCode = json['statusCode'];
    _errors = json['errors'] != null ? json['errors'].cast<String>() : [];
  }
  Data? _data;
  bool? _isSuccess;
  num? _statusCode;
  List<String>? _errors;
LoginResp copyWith({  Data? data,
  bool? isSuccess,
  num? statusCode,
  List<String>? errors,
}) => LoginResp(  data: data ?? _data,
  isSuccess: isSuccess ?? _isSuccess,
  statusCode: statusCode ?? _statusCode,
  errors: errors ?? _errors,
);
  Data? get data => _data;
  bool? get isSuccess => _isSuccess;
  num? get statusCode => _statusCode;
  List<String>? get errors => _errors;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_data != null) {
      map['data'] = _data?.toJson();
    }
    map['isSuccess'] = _isSuccess;
    map['statusCode'] = _statusCode;
    map['errors'] = _errors;
    return map;
  }

}

/// isSuccess : true
/// isEmailNotConfirmed : true
/// token : {"expiresIn":"2022-08-22T19:29:13.718Z","accessToken":"string"}

Data dataFromJson(String str) => Data.fromJson(json.decode(str));
String dataToJson(Data data) => json.encode(data.toJson());
class Data {
  Data({
      bool? isSuccess, 
      bool? isEmailNotConfirmed, 
      Token? token,}){
    _isSuccess = isSuccess;
    _isEmailNotConfirmed = isEmailNotConfirmed;
    _token = token;
}

  Data.fromJson(dynamic json) {
    _isSuccess = json['isSuccess'];
    _isEmailNotConfirmed = json['isEmailNotConfirmed'];
    _token = json['token'] != null ? Token.fromJson(json['token']) : null;
  }
  bool? _isSuccess;
  bool? _isEmailNotConfirmed;
  Token? _token;
Data copyWith({  bool? isSuccess,
  bool? isEmailNotConfirmed,
  Token? token,
}) => Data(  isSuccess: isSuccess ?? _isSuccess,
  isEmailNotConfirmed: isEmailNotConfirmed ?? _isEmailNotConfirmed,
  token: token ?? _token,
);
  bool? get isSuccess => _isSuccess;
  bool? get isEmailNotConfirmed => _isEmailNotConfirmed;
  Token? get token => _token;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['isSuccess'] = _isSuccess;
    map['isEmailNotConfirmed'] = _isEmailNotConfirmed;
    if (_token != null) {
      map['token'] = _token?.toJson();
    }
    return map;
  }

}

/// expiresIn : "2022-08-22T19:29:13.718Z"
/// accessToken : "string"

Token tokenFromJson(String str) => Token.fromJson(json.decode(str));
String tokenToJson(Token data) => json.encode(data.toJson());
class Token {
  Token({
      String? expiresIn, 
      String? accessToken,}){
    _expiresIn = expiresIn;
    _accessToken = accessToken;
}

  Token.fromJson(dynamic json) {
    _expiresIn = json['expiresIn'];
    _accessToken = json['accessToken'];
  }
  String? _expiresIn;
  String? _accessToken;
Token copyWith({  String? expiresIn,
  String? accessToken,
}) => Token(  expiresIn: expiresIn ?? _expiresIn,
  accessToken: accessToken ?? _accessToken,
);
  String? get expiresIn => _expiresIn;
  String? get accessToken => _accessToken;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['expiresIn'] = _expiresIn;
    map['accessToken'] = _accessToken;
    return map;
  }

}