import 'dart:convert';
import 'dart:developer';

import 'package:ecomerce_ozzymart/controllers/cart_controller.dart';
import 'package:ecomerce_ozzymart/controllers/delivery_addres_controllers.dart';
import 'package:ecomerce_ozzymart/services/api_const.dart';
import 'package:ecomerce_ozzymart/utils/SharedPref.dart';
import 'package:get/get.dart';

import '../models/CartListItems.dart';
import '../models/CreateOrderResp.dart';
import '../models/PaymentResponse.dart';
import '../services/remote_services.dart';

class OrderRepo {
  RemoteServices remoteServices;

  OrderRepo({required this.remoteServices});

  Future<CreateOrderResp> createOrder() async {
    var userID = await Helper.getUserData(Constants.USERID);
    var address = "";
    var deliveryItem =
        Get.find<DeliveryAddressController>().defaultAddressItem.value;

    var orderItems = Get.find<CartController>().onlineCartItemList.value;

    var orderItemsStr = "[";

    // for (var item in orderItems) {
    //   orderItemsStr = "${cartItemsToJson(item)},";
    // }

    orderItems.asMap().forEach((index, item) {
      if (orderItemsStr.length - 1 == index) {
        orderItemsStr = cartItemsToJson(item);
      } else {
        orderItemsStr = "${cartItemsToJson(item)},";
      }
      //print('index: $index, element: $element');
    });

    orderItemsStr += "]";

    // var orderItemJson  = json.encode(orderItemsStr) ;

    //var orderItemJson = cartItemsToJson( orderItems );
    var resBody = {};

    // {"id":"0f0c6c9c-cc4a-4c8a-2751-08db808339d5","countryId":"85a17192-8a75-4ba8-6d83-08db3f220b69",
    // "country":"Bangladesh","divisionId":"c31b497b-e329-4bb8-1053-08db3ff35b6a","division":"Dhaka",
    // "districtId":"c1a28f81-e39d-4a50-238e-08db488d5df6","district":"Dhaka",
    // "policeStationId":"76fc4475-1e9c-4753-9ebe-05f6932d7cca",
    // "policeStation":"Dakshinkhan","postOffice":"Rafayetpur","zipcode":1233,
    // "addressLine":"ddddddddddd","addressType":1}

    if (deliveryItem != null) {
      var json = await Helper.getUserData(Constants.USERDATA) ;

      var data = cartListItemsFromJson(json);

      resBody["addressLine"] = deliveryItem.addressLine;

      resBody["phone"] = data.data?.phone ?? "";
      resBody["email"] = "rahatshovo.dev@gmail.com" ?? "";
      resBody["firstName"] = data.data?.firstName ?? "";
      resBody["lastName"] = data.data?.lastName ?? "";
      resBody["countryId"] = deliveryItem.countryId;
      resBody["divisionId"] = deliveryItem.divisionId;
      resBody["districtId"] = deliveryItem.districtId;
      resBody["policeStationId"] = deliveryItem.policeStationId;
      resBody["postOffice"] = deliveryItem.postOffice;
      resBody["zipcode"] = deliveryItem.zipcode;

      // address = json.encode(resBody);
    }
    var  shipping = resBody ;
    var billing = resBody  ;
    shipping["addressType"] = 1;
    billing["addressType"] = 2;

    var _body = json.encode({
      "remarks": "order from mobile",
      "userId": userID,
      "billingAddress": billing,
      "deliveryAddress": shipping,
      "orderDetails": orderItems
    });

    // String jsonfixed = _body.replaceAll(r"\", "");
    log(_body);

    var response =
        await remoteServices.postRequest(ApiConstants.createOrder, _body, true);

    log("${response.statusCode}");

    if (response.statusCode == 200) {
      var jsonString = response.body;
      print(jsonString);
      return createOrderRespFromJson(jsonString);
    } else {
      var resp = CreateOrderResp(
          data: null,
          isSuccess: false,
          statusCode: response.statusCode,
          errors: ["Request Failed With ${response.statusCode}"]);
      return resp;
    }
  }

  //2b07405-9506-4be7-bbb4-08dae4fbd986
  Future<PaymentResponse> processPayment(String id) async {
    var _body = json.encode({
      "orderId": id,
    });

    var response = await remoteServices.postRequest(
        ApiConstants.transactionEndpoint, _body, true);

    print("process payment ->, ${response.body}");

    if (response.statusCode == 200) {
      var jsonString = response.body;
      log("payment Data -> $jsonString");
      return paymentResponseFromJson(jsonString);
    } else {
      var resp = PaymentResponse(
          data: null,
          isSuccess: false,
          statusCode: response.statusCode,
          errors: ["Request Failed With ${response.statusCode}"]);
      return resp;
    }
  }

  Future<PaymentResponse> processOrderPaymentRequest(
      Map<String, dynamic> data) async {
    var _body = json.encode(data);

    var response = await remoteServices.postRequest(
        ApiConstants.transactionEndpoint, _body.toString(), true);

    print("process payment ->, ${response.statusCode}");

    if (response.statusCode == 200) {
      var jsonString = response.body;
      print("process payment -$jsonString");
      return paymentResponseFromJson(jsonString);
    } else {
      var resp = PaymentResponse(
          data: null,
          isSuccess: false,
          statusCode: response.statusCode,
          errors: ["Request Failed With ${response.statusCode}"]);
      return resp;
    }
  }
}
