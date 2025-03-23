import 'dart:convert';

import 'package:ecomerce_ozzymart/models/AddressResp.dart';
import 'package:ecomerce_ozzymart/models/LoginResp.dart';
import 'package:ecomerce_ozzymart/models/ProductListResp.dart';
import 'package:ecomerce_ozzymart/services/api_const.dart';
import 'package:flutter/cupertino.dart';

import '../services/remote_services.dart';

class AuthRepo {
  RemoteServices remoteServices;

  AuthRepo({required this.remoteServices});

  Future<LoginResp> userLogin(String email, String password) async {
    var _body = json.encode({"email": email, "password": password});

    var response = await remoteServices.postRequest(
        ApiConstants.usersLoginEndpoint, _body, false);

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

  Future<LoginResp> userRegister(String email, String password , String fname , String lname ,
      String phone , String countryID , String divisionID ,
      String disctrictID , String postOfficeID , String postOfficeName ) async {
    var _body = json.encode({
      "email": email,
      "password": password,
      "firstName": fname,
      "lastName": lname,
      "companyName": "",
      "phoneNumber": phone,
      "countryId": countryID,
      "divisionId": divisionID,
      "districtId": disctrictID,
      "policeStationId": postOfficeID,
      "postOffice": postOfficeName,
      "zipCode": 1230,
      "addressLine": "",
      "emailConfirmWebUrl": ""
    });

    print(_body);

    var response = await remoteServices.postRequest(
        ApiConstants.usersRegisterEndpoint, _body, false);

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

  Future<ProductListResp> fetchProducts(String page) async {
    Map<String, String> qParams = {'pageIndex': "{0}", 'pageSize': "{12}"};
    print("link query -> $qParams");
    var response = await remoteServices.getRequest(
        ApiConstants.allProducts, "", false, qParams);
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

  Future<AddressResp> fetchCountries() async {
    Map<String, String> qParams = {};
    var response = await remoteServices.getRequest(
        ApiConstants.getCountry, "", false, qParams);
    if (response.statusCode == 200) {
      var jsonString = response.body;
      debugPrint(jsonString);
      return addressRespFromJson(jsonString);
    } else {
      var resp = AddressResp(
          data: null,
          isSuccess: false,
          statusCode: response.statusCode,
          errors: ["Request Failed With ${response.statusCode}"]);
      return resp;
    }
  }


  Future<AddressResp> fetchDivisions(String countryID ) async {
    Map<String, String> qParams = {};
    var response = await remoteServices.getRequest(
        "${ApiConstants.getDivision}/$countryID", "", false, qParams);
    if (response.statusCode == 200) {
      var jsonString = response.body;
      debugPrint(jsonString);
      return addressRespFromJson(jsonString);
    } else {
      var resp = AddressResp(
          data: null,
          isSuccess: false,
          statusCode: response.statusCode,
          errors: ["Request Failed With ${response.statusCode}"]);
      return resp;
    }
  }

  Future<AddressResp> fetchDistricts(String divisionID ) async {
    Map<String, String> qParams = {};
    var response = await remoteServices.getRequest(
        "${ApiConstants.getDistrict}/$divisionID", "", false, qParams);
    if (response.statusCode == 200) {
      var jsonString = response.body;
      debugPrint(jsonString);
      return addressRespFromJson(jsonString);
    } else {
      var resp = AddressResp(
          data: null,
          isSuccess: false,
          statusCode: response.statusCode,
          errors: ["Request Failed With ${response.statusCode}"]);
      return resp;
    }
  }

  Future<AddressResp> fetchPoliceStation(String districtID ) async {
    Map<String, String> qParams = {};
    var response = await remoteServices.getRequest(
        "${ApiConstants.getPoliceStation}/$districtID", "", false, qParams);
    if (response.statusCode == 200) {
      var jsonString = response.body;
      debugPrint(jsonString);
      return addressRespFromJson(jsonString);
    } else {
      var resp = AddressResp(
          data: null,
          isSuccess: false,
          statusCode: response.statusCode,
          errors: ["Request Failed With ${response.statusCode}"]);
      return resp;
    }
  }



}




