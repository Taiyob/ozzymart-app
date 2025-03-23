import 'dart:convert';
/// isSuccess : true
/// statusCode : 200
/// previousOrderItem : [{"id":"3adf8c31-f130-49e9-0ea3-08dacada4cff","remarks":null,"orderNo":"OD638045337763475889","orderDate":"0001-01-01T00:00:00","totalAmount":140,"totalItem":1,"orderStatus":2,"paymentStatus":1},{"id":"c68a7f99-9b51-4e34-0ebb-08dacada4cff","remarks":null,"orderNo":"OD638045338537632849","orderDate":"0001-01-01T00:00:00","totalAmount":140,"totalItem":1,"orderStatus":9,"paymentStatus":0},{"id":"76528777-1fa2-46c8-0ed3-08dacada4cff","remarks":null,"orderNo":"OD638045339192567064","orderDate":"0001-01-01T00:00:00","totalAmount":140,"totalItem":1,"orderStatus":9,"paymentStatus":0},{"id":"c8d63928-a74a-40cd-0eeb-08dacada4cff","remarks":null,"orderNo":"OD638045339524721612","orderDate":"0001-01-01T00:00:00","totalAmount":320,"totalItem":1,"orderStatus":9,"paymentStatus":1},{"id":"e7e8ceae-2fa7-4de7-0f03-08dacada4cff","remarks":null,"orderNo":"OD638045341257421361","orderDate":"0001-01-01T00:00:00","totalAmount":60,"totalItem":1,"orderStatus":2,"paymentStatus":1},{"id":"04d9b417-d4f0-4b40-0f1b-08dacada4cff","remarks":null,"orderNo":"OD638045341485439578","orderDate":"0001-01-01T00:00:00","totalAmount":40,"totalItem":1,"orderStatus":2,"paymentStatus":1},{"id":"71f5d4d9-f945-4f7f-db27-08dacd43ecf4","remarks":null,"orderNo":"OD638047992131108805","orderDate":"0001-01-01T00:00:00","totalAmount":140,"totalItem":1,"orderStatus":2,"paymentStatus":1},{"id":"f8708ae8-8d89-4e05-07e4-08dada848518","remarks":null,"orderNo":"OD638062560745785674","orderDate":"2022-12-10T08:01:14.5809093","totalAmount":890,"totalItem":3,"orderStatus":1,"paymentStatus":0},{"id":"996e2873-423d-4538-366a-08dae2628eca","remarks":null,"orderNo":"OD638071213697963223","orderDate":"2022-12-20T08:22:49.7986614","totalAmount":6470,"totalItem":4,"orderStatus":2,"paymentStatus":1},{"id":"dded1e26-30fe-4c15-36ae-08dae2628eca","remarks":null,"orderNo":"OD638071219851959432","orderDate":"2022-12-20T08:33:05.1960363","totalAmount":60,"totalItem":1,"orderStatus":2,"paymentStatus":1},{"id":"8d0e265b-4a44-42e8-4a45-08dae2643466","remarks":null,"orderNo":"OD638071217957130919","orderDate":"2022-12-20T08:29:55.7160372","totalAmount":60,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"d2b07405-9506-4be7-bbb4-08dae4fbd986","remarks":"order from mobile","orderNo":"OD638074072270233717","orderDate":"2022-12-23T15:47:07.0254903","totalAmount":700,"totalItem":2,"orderStatus":1,"paymentStatus":0},{"id":"b56208e7-0bcb-4b09-0646-08dae5073698","remarks":"order from mobile","orderNo":"OD638074121880344829","orderDate":"2022-12-23T17:09:48.0368441","totalAmount":30,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"89e1718b-424c-4e4b-c6ad-08dae597938f","remarks":null,"orderNo":"OD638074736776378316","orderDate":"2022-12-24T10:14:37.6420073","totalAmount":60,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"b16dc132-5621-4172-8153-08dae59adb38","remarks":null,"orderNo":"OD638074751632233024","orderDate":"2022-12-24T10:39:23.2253662","totalAmount":120,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"4ae3c065-cd41-4b3e-ab5b-08dae5a0492d","remarks":null,"orderNo":"OD638074777557122812","orderDate":"2022-12-24T11:22:35.7149355","totalAmount":660,"totalItem":2,"orderStatus":1,"paymentStatus":0},{"id":"358322cb-9e32-4c92-487c-08dae66979d2","remarks":"order from mobile","orderNo":"OD638075658662019894","orderDate":"2022-12-25T11:51:06.2058781","totalAmount":320,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"f3b36dd0-d703-4d93-4889-08dae66979d2","remarks":"order from mobile","orderNo":"OD638075658778472902","orderDate":"2022-12-25T11:51:17.8474659","totalAmount":320,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"7c662cc5-befd-4a4b-4895-08dae66979d2","remarks":"order from mobile","orderNo":"OD638075660180922273","orderDate":"2022-12-25T11:53:38.0924009","totalAmount":320,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"b112f354-8c07-4840-48a3-08dae66979d2","remarks":"order from mobile","orderNo":"OD638075661081991514","orderDate":"2022-12-25T11:55:08.1991732","totalAmount":320,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"66f5bdd4-34d3-4170-48b9-08dae66979d2","remarks":"order from mobile","orderNo":"OD638075661879392228","orderDate":"2022-12-25T11:56:27.939241","totalAmount":120,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"ddc52350-b727-4e79-a4f5-08dae67a557a","remarks":"order from mobile","orderNo":"OD638075716715291304","orderDate":"2022-12-25T13:27:51.5318783","totalAmount":160,"totalItem":2,"orderStatus":1,"paymentStatus":0},{"id":"38deb1cd-340a-4495-31b2-08dae68b5c74","remarks":null,"orderNo":"OD638075783786466853","orderDate":"2022-12-25T15:19:38.6487732","totalAmount":60,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"371e9a7a-b339-4a3d-499a-08dae690f1d1","remarks":null,"orderNo":"OD638075811483146037","orderDate":"2022-12-25T16:05:48.3171589","totalAmount":30,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"48553df5-31ac-4f57-49be-08dae690f1d1","remarks":"order from mobile","orderNo":"OD638075813055329160","orderDate":"2022-12-25T16:08:25.5332354","totalAmount":360,"totalItem":2,"orderStatus":1,"paymentStatus":0},{"id":"59053ac8-5e4a-4576-49eb-08dae690f1d1","remarks":"order from mobile","orderNo":"OD638075815032067426","orderDate":"2022-12-25T16:11:43.2069371","totalAmount":60,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"8b7b8682-84c5-4326-49f8-08dae690f1d1","remarks":"order from mobile","orderNo":"OD638075815627804973","orderDate":"2022-12-25T16:12:42.7805058","totalAmount":60,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"2698c3b1-5b35-4acd-0267-08dae7e5bcbb","remarks":"string","orderNo":"OD638077271143690699","orderDate":"2022-12-27T08:38:34.3713121","totalAmount":60,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"055473bf-0f50-47c4-5bd8-08dae7ee23eb","remarks":"string","orderNo":"OD638077307234023325","orderDate":"2022-12-27T09:38:43.4051541","totalAmount":60,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"a45b4235-121c-48cb-280f-08daeb166913","remarks":"order from mobile","orderNo":"OD638080778728263834","orderDate":"2022-12-31T10:04:32.8287456","totalAmount":60,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"491b05e7-3f8e-4cc2-281d-08daeb166913","remarks":"string","orderNo":"OD638080779745029421","orderDate":"2022-12-31T10:06:14.5030426","totalAmount":60,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"421b041b-f736-4bb2-2825-08daeb166913","remarks":"string","orderNo":"OD638080779765385629","orderDate":"2022-12-31T10:06:16.5385679","totalAmount":60,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"df6a47a1-615f-4e8d-3042-08daeb178bb8","remarks":"order from mobile","orderNo":"OD638080784513894087","orderDate":"2022-12-31T10:14:11.3921867","totalAmount":60,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"5fa0c8d5-a8a1-433b-304e-08daeb178bb8","remarks":"order from mobile","orderNo":"OD638080785263290534","orderDate":"2022-12-31T10:15:26.3291868","totalAmount":60,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"8be99f66-f0fb-4f28-305a-08daeb178bb8","remarks":"order from mobile","orderNo":"OD638080785787382557","orderDate":"2022-12-31T10:16:18.7382701","totalAmount":60,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"1ef18f3e-20b2-452e-3066-08daeb178bb8","remarks":"order from mobile","orderNo":"OD638080787597255421","orderDate":"2022-12-31T10:19:19.7255678","totalAmount":60,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"32e54805-a8c1-4be0-3072-08daeb178bb8","remarks":"order from mobile","orderNo":"OD638080788764237112","orderDate":"2022-12-31T10:21:16.423745","totalAmount":60,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"f48f1693-7b11-48d3-07eb-08daeb41fd21","remarks":"order from mobile","orderNo":"OD638080972432710581","orderDate":"2022-12-31T15:27:23.2729139","totalAmount":30,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"ab42f441-93c1-4662-a10a-08daeb48ee9a","remarks":"order from mobile","orderNo":"OD638080995926098581","orderDate":"2022-12-31T16:06:32.612205","totalAmount":60,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"93d0f9e2-7ca0-4db7-a121-08daeb48ee9a","remarks":"order from mobile","orderNo":"OD638080999667300766","orderDate":"2022-12-31T16:12:46.7303303","totalAmount":60,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"0095ff91-eaf1-47db-a13e-08daeb48ee9a","remarks":"order from mobile","orderNo":"OD638081001469724954","orderDate":"2022-12-31T16:15:46.9727423","totalAmount":30,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"98ed1f7f-5cee-4897-a159-08daeb48ee9a","remarks":"order from mobile","orderNo":"OD638081005511862896","orderDate":"2022-12-31T16:22:31.1862973","totalAmount":30,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"e21b9096-1595-4cce-a170-08daeb48ee9a","remarks":"order from mobile","orderNo":"OD638081006426624090","orderDate":"2022-12-31T16:24:02.6624166","totalAmount":60,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"5b98cfba-b075-4d31-54dc-08daeb5cc199","remarks":"order from mobile","orderNo":"OD638081083092294153","orderDate":"2022-12-31T18:31:49.2317205","totalAmount":900,"totalItem":2,"orderStatus":1,"paymentStatus":0},{"id":"2299e54f-5359-45a7-5507-08daeb5cc199","remarks":"order from mobile","orderNo":"OD638081085242881178","orderDate":"2022-12-31T18:35:24.2882926","totalAmount":30,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"417a51d6-1b86-430b-5517-08daeb5cc199","remarks":"order from mobile","orderNo":"OD638081085286242680","orderDate":"2022-12-31T18:35:28.6243456","totalAmount":30,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"61d728a1-34d6-46ad-5526-08daeb5cc199","remarks":"order from mobile","orderNo":"OD638081085324393396","orderDate":"2022-12-31T18:35:32.4393445","totalAmount":30,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"cabfe326-3548-45d3-5543-08daeb5cc199","remarks":"order from mobile","orderNo":"OD638081085927410262","orderDate":"2022-12-31T18:36:32.7410452","totalAmount":60,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"009d9cdb-6993-48a0-555d-08daeb5cc199","remarks":"order from mobile","orderNo":"OD638081086448150569","orderDate":"2022-12-31T18:37:24.8150634","totalAmount":60,"totalItem":1,"orderStatus":1,"paymentStatus":0},{"id":"8cc975c4-aa7b-4425-557b-08daeb5cc199","remarks":"order from mobile","orderNo":"OD638081087173644885","orderDate":"2022-12-31T18:38:37.3645048","totalAmount":60,"totalItem":1,"orderStatus":1,"paymentStatus":0}]
/// errors : []

PreviousOrderResp previousOrderRespFromJson(String str) => PreviousOrderResp.fromJson(json.decode(str));
String previousOrderRespToJson(PreviousOrderResp data) => json.encode(data.toJson());
class PreviousOrderResp {
  PreviousOrderResp({
      bool? isSuccess, 
      num? statusCode, 
      List<PreviousOrderItem>? previousOrderItem, 
      List<String>? errors,}){
    _isSuccess = isSuccess;
    _statusCode = statusCode;
    _previousOrderItem = previousOrderItem;
    _errors = errors;
}

  PreviousOrderResp.fromJson(dynamic json) {
    _isSuccess = json['isSuccess'];
    _statusCode = json['statusCode'];
    if (json['data'] != null) {
      _previousOrderItem = [];
      json['data'].forEach((v) {
        _previousOrderItem?.add(PreviousOrderItem.fromJson(v));
      });
    }
    if (json['errors'] != null) {
      _errors = json['errors'] != null ? json['errors'].cast<String>() : [];
    }
  }
  bool? _isSuccess;
  num? _statusCode;
  List<PreviousOrderItem>? _previousOrderItem;
  List<String>? _errors;
PreviousOrderResp copyWith({  bool? isSuccess,
  num? statusCode,
  List<PreviousOrderItem>? previousOrderItem,
  List<String>? errors,
}) => PreviousOrderResp(  isSuccess: isSuccess ?? _isSuccess,
  statusCode: statusCode ?? _statusCode,
  previousOrderItem: previousOrderItem ?? _previousOrderItem,
  errors: errors ?? _errors,
);
  bool? get isSuccess => _isSuccess;
  num? get statusCode => _statusCode;
  List<PreviousOrderItem>? get previousOrderItem => _previousOrderItem;
  List<String>? get errors => _errors;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['isSuccess'] = _isSuccess;
    map['statusCode'] = _statusCode;
    if (_previousOrderItem != null) {
      map['data'] = _previousOrderItem?.map((v) => v.toJson()).toList();
    }
    if (_errors != null) {
      map['errors'] = _errors;
    }
    return map;
  }

}

/// id : "3adf8c31-f130-49e9-0ea3-08dacada4cff"
/// remarks : null
/// orderNo : "OD638045337763475889"
/// orderDate : "0001-01-01T00:00:00"
/// totalAmount : 140
/// totalItem : 1
/// orderStatus : 2
/// paymentStatus : 1

PreviousOrderItem previousOrderItemFromJson(String str) => PreviousOrderItem.fromJson(json.decode(str));
String previousOrderItemToJson(PreviousOrderItem data) => json.encode(data.toJson());
class PreviousOrderItem {
  PreviousOrderItem({
      String? id,
      String? remarks,
      String? orderNo, 
      String? orderDate, 
      num? totalAmount, 
      num? totalItem, 
      num? orderStatus, 
      num? paymentStatus}){
    _id = id;
    _remarks = remarks;
    _orderNo = orderNo;
    _orderDate = orderDate;
    _totalAmount = totalAmount;
    _totalItem = totalItem;
    _orderStatus = orderStatus;
    _paymentStatus = paymentStatus;
}

  PreviousOrderItem.fromJson(dynamic json) {
    _id = json['id'];
    _remarks = json['remarks'];
    _orderNo = json['orderNo'];
    _orderDate = json['orderDate'];
    _totalAmount = json['totalAmount'];
    _totalItem = json['totalItem'];
    _orderStatus = json['orderStatus'];
    _paymentStatus = json['paymentStatus'];
  }
  String? _id;
  String? _remarks;
  String? _orderNo;
  String? _orderDate;
  num? _totalAmount;
  num? _totalItem;
  num? _orderStatus;
  num? _paymentStatus;
PreviousOrderItem copyWith({  String? id,
  String? remarks,
  String? orderNo,
  String? orderDate,
  num? totalAmount,
  num? totalItem,
  num? orderStatus,
  num? paymentStatus,
}) => PreviousOrderItem(  id: id ?? _id,
  remarks: remarks ?? _remarks,
  orderNo: orderNo ?? _orderNo,
  orderDate: orderDate ?? _orderDate,
  totalAmount: totalAmount ?? _totalAmount,
  totalItem: totalItem ?? _totalItem,
  orderStatus: orderStatus ?? _orderStatus,
  paymentStatus: paymentStatus ?? _paymentStatus,
);
  String? get id => _id;
  String? get remarks => _remarks;
  String? get orderNo => _orderNo;
  String? get orderDate => _orderDate;
  num? get totalAmount => _totalAmount;
  num? get totalItem => _totalItem;
  num? get orderStatus => _orderStatus;
  num? get paymentStatus => _paymentStatus;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['remarks'] = _remarks;
    map['orderNo'] = _orderNo;
    map['orderDate'] = _orderDate;
    map['totalAmount'] = _totalAmount;
    map['totalItem'] = _totalItem;
    map['orderStatus'] = _orderStatus;
    map['paymentStatus'] = _paymentStatus;
    return map;
  }

}