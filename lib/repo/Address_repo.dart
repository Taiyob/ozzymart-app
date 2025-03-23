import 'package:ecomerce_ozzymart/models/DeliveryListResp.dart';
import 'package:ecomerce_ozzymart/models/ProductListResp.dart';
import 'package:ecomerce_ozzymart/repo/ProductDetailsResp.dart';
import 'package:ecomerce_ozzymart/services/api_const.dart';

import '../models/LoginResp.dart';
import '../services/remote_services.dart';

class DeliveryAddressRepo {
  RemoteServices remoteServices;

  DeliveryAddressRepo({required this.remoteServices});

  Future<DeliveryListResp> fetchAllDeliveryAddress(String user_id) async {

    Map<String, String> qParams = {};

    var response = await remoteServices.getRequest("/address", "", true,  qParams);


    print("address");
    print(response.body);
    print(response.statusCode);
    print(user_id);
    if (response.statusCode == 200) {
      var jsonString = response.body;

      print(jsonString);
      return deliveryListRespFromJson(jsonString);

    } else {
      var resp = DeliveryListResp(
          data: null,
          isSuccess: false,
          statusCode: response.statusCode,
          errors: ["Request Failed With ${response.statusCode}"]);
      return resp;
    }
  }

  Future<LoginResp> createAddress(String body  ) async {
    var _body = body;

    var response = await remoteServices.postRequest(
        ApiConstants.createAddress, _body, true );

    var jsonString = response.body;
    print(jsonString);

    if (response.statusCode == 200) {
      var jsonString = response.body;
      print(jsonString);
      return loginRespFromJson(jsonString);
    } else {
      var resp = LoginResp(
          data: null,
          isSuccess: false,
          statusCode: response.statusCode,
          errors: ["Request Failed With ${response.statusCode}"]);
      return resp;
    }
  }


  Future<ProductDetailsResp?> fetchProductDetails(String productID) async {
    Map<String, String> qParams = {};
    var response = await remoteServices.getRequest(
        "${ApiConstants.productDetails}/$productID", "", false, qParams);

    print("${ApiConstants.productDetails}/$productID");
    if (response.statusCode == 200) {
      var jsonString = response.body;
      print(jsonString);
      return productDetailsRespFromJson(jsonString);
    } else {
      var resp = ProductDetailsResp(
          data: null,
          isSuccess: false,
          statusCode: response.statusCode,
          errors: ["Request Failed With ${response.statusCode}"]);
      return resp;
    }
  }
}
