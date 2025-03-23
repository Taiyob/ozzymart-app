import 'dart:convert';

import 'package:ecomerce_ozzymart/models/CartListItems.dart';
import 'package:ecomerce_ozzymart/models/LoginResp.dart';
import 'package:ecomerce_ozzymart/models/ProductListResp.dart';
import 'package:ecomerce_ozzymart/services/api_const.dart';

import '../models/CartResp.dart';
import '../services/remote_services.dart';
import '../utils/SharedPref.dart';

class CartRepo {
  RemoteServices remoteServices;

  CartRepo({required this.remoteServices});

  Future<CartResp> AddProductInTheCart(String productID ) async {
    var _body = json.encode({

        "productCombinationId": productID,
        "quantity": 1

    });

    print("jeosn => ${_body.toString()}");





    var response = await remoteServices.postRequest(
        ApiConstants.postCartItem , _body, true);

    if (response.statusCode == 200) {
      var jsonString = response.body;
      print("--> $jsonString");
      return cartRespFromJson(jsonString);
    } else {
      print("${response.request?.url.toString()} ppl eror ${response.statusCode}");
      var resp = CartResp(
          isSuccess: false,
          statusCode: response.statusCode,
          errors: ["Request Failed With ${response.statusCode}"]);
      return resp;
    }
  }


  Future<CartResp> updateProductInTheCart(String productID , String qty  ) async {
    var _body = json.encode({
      "cartItems" : [
        {"id": productID, "quantity": qty}
      ]
    });

    print("jeosn => ${_body.toString()}");

    var response = await remoteServices.putRequest(
        ApiConstants.postCartItem , _body, true);

    if (response.statusCode == 200) {
      var jsonString = response.body;
      print("--> $jsonString");
      return cartRespFromJson(jsonString);
    } else {
      print("${response.request?.url.toString()} ppl eror ${response.statusCode}");
      var resp = CartResp(
          isSuccess: false,
          statusCode: response.statusCode,
          errors: ["Request Failed With ${response.statusCode}"]);
      return resp;
    }
  }


  Future<CartResp> deleteProductInTheCart(String _body ) async {
    print("jeosn => ${_body.toString()}");
   // var token =  await Helper.getUserData(Constants.TOKEN);
    var response = await remoteServices
        .putRequest(ApiConstants.postCartItem , _body, true );

    if (response.statusCode == 200) {
      var jsonString = response.body;
      print("--> $jsonString");
      return cartRespFromJson(jsonString);
    } else {
      print("${response.request?.url.toString()} ppl eror ${response.statusCode}");
      var resp = CartResp(
          isSuccess: false,
          statusCode: response.statusCode,
          errors: ["Request Failed With ${response.statusCode}"]);
      return resp;
    }
  }

  Future<CartListItems> getAllCartItems( ) async {

    var token =  await Helper.getUserData(Constants.TOKEN);

    var response = await remoteServices
        .getRequest(
        ApiConstants.getAllCarts, "" , false , null
    );


    if (response.statusCode == 200) {
      var jsonString = response.body;
      print("--> $jsonString");
      Helper.saveUserData(Constants.USERDATA, jsonString );
      return cartListItemsFromJson(jsonString);
    } else {

      var resp = CartListItems(
          isSuccess: false,
          statusCode: response.statusCode,
          errors: ["Request Failed With ${response.statusCode}"]);
      return resp;
    }
  }

}
