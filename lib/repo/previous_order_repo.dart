import 'dart:convert';
import 'dart:developer';

import 'package:ecomerce_ozzymart/controllers/cart_controller.dart';
import 'package:ecomerce_ozzymart/controllers/delivery_addres_controllers.dart';
import 'package:ecomerce_ozzymart/models/PreviousOrderDetails.dart';
import 'package:ecomerce_ozzymart/models/PreviousOrderResp.dart';
import 'package:ecomerce_ozzymart/services/api_const.dart';
import 'package:ecomerce_ozzymart/utils/SharedPref.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../models/CartListItems.dart';
import '../models/CreateOrderResp.dart';
import '../models/PaymentResponse.dart';
import '../services/remote_services.dart';

class PreviousOrderRepo {
  RemoteServices remoteServices;

  PreviousOrderRepo({required this.remoteServices});

  Future<PreviousOrderResp> getPreviousOrder() async  {
    Map<String, String> qParams = {};

    var userID = await Helper.getUserData(Constants.USERID);
    var response = await remoteServices.getRequest(
        "/user/orders/$userID", "", false,  qParams);
    if (response.statusCode == 200) {
      var jsonString = response.body;
      print(jsonString);
      return previousOrderRespFromJson(jsonString);
    } else {
      var resp = PreviousOrderResp(
          previousOrderItem: null,
          isSuccess: false,
          statusCode: response.statusCode,
          errors: ["Request Failed With ${response.statusCode}"]);
      return resp;
    }
  }

  Future<PreviousOrderDetails> getPreviousOrderDetails(String orderId ) async  {
    Map<String, String> qParams = {};


    var response = await remoteServices.getRequest(
        "${ApiConstants.previousOrderDetails}/$orderId", "", false,  qParams);

    if (response.statusCode == 200) {
      var jsonString = response.body;

      if (kDebugMode) {
        print(jsonString);
      }
      return previousOrderDetailsFromJson(jsonString);
    } else {
      var resp = PreviousOrderDetails(
          data: null,
          isSuccess: false,
          statusCode: response.statusCode,
          errors: ["Request Failed With ${response.statusCode}"]);
      return resp;
    }
  }
}
