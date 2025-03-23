import 'dart:convert';

import 'package:ecomerce_ozzymart/models/CategoryResponse.dart';
import 'package:ecomerce_ozzymart/models/ProductListResp.dart';
import 'package:ecomerce_ozzymart/repo/ProductDetailsResp.dart';
import 'package:ecomerce_ozzymart/services/api_const.dart';

import '../services/remote_services.dart';

class ProductRepo {
  RemoteServices remoteServices;

  ProductRepo({required this.remoteServices});

  Future<ProductListResp> fetchProducts(String page) async {
    Map<String, String> qParams = {'limit': "13"};

    var _body = jsonEncode(qParams);

    var response = await remoteServices.postRequest(
        ApiConstants.allProducts,  _body , false );
    if (response.statusCode == 200) {
      var jsonString = response.body;
      print(jsonString);
      return productListRespFromJson(jsonString);
    } else {
      var resp = ProductListResp(
          data: null,
          isSuccess: false,
          statusCode: response.statusCode,
          errors: ["Request Failed With ${response.statusCode}"]);
      return resp;
    }
  }

  Future<ProductListResp> fetchProductsWithCateGory(String page , String category ) async {
    Map<String, String> qParams = {'limit': "13" , "categoryId": category};

    var _body = jsonEncode(qParams);

    print(_body);


    var response = await remoteServices.postRequest(
        ApiConstants.allProducts,  _body , false );
    if (response.statusCode == 200) {
      var jsonString = response.body;
      print(jsonString);
      return productListRespFromJson(jsonString);
    } else {
      var resp = ProductListResp(
          data: null,
          isSuccess: false,
          statusCode: response.statusCode,
          errors: ["Request Failed With ${response.statusCode}"]);
      return resp;
    }
  }

  Future<CategoryResponse> fetchCategoryList() async {
    Map<String, String> qParams = {};
    var response = await remoteServices.getRequest(ApiConstants.categoryList,  "" , false  , qParams );
    if (response.statusCode == 200) {
      var jsonString = response.body;
      print(jsonString);
      return categoryResponseFromJson(jsonString);
    } else {
      var resp = CategoryResponse(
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

  Future<ProductListResp> searchProducts(String page, Map<String, Object> qParams  ) async {
    

    var _body = jsonEncode(qParams);

    var response = await remoteServices.postRequest(
        ApiConstants.searchProducts,  _body , false );
    if (response.statusCode == 200) {
      var jsonString = response.body;
      print(jsonString);
      print(response.request?.url.toString());
      print(response.headers.toString());
      print(_body.toString());
      return productListRespFromJson(jsonString);
    } else {
      var resp = ProductListResp(
          data: null,
          isSuccess: false,
          statusCode: response.statusCode,
          errors: ["Request Failed With ${response.statusCode}"]);
      return resp;
    }
  }
}
