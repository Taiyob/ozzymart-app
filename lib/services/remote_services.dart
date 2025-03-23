import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import '../utils/SharedPref.dart';
import 'api_const.dart';

class RemoteServices {
  static var client = http.Client();



  Future<http.Response> getRequest(String path, String token, bool isAuth,
      Map<String, String>? qParams) async {
    qParams ??= <String, String>{};
    var token = await Helper.getUserData(Constants.TOKEN);
    print(token);
    // var uri = Uri(
    //   scheme: 'https',
    //   host: ApiConstants.Url,
    //   path: path,
    //   fragment: 'baz',
    //   queryParameters: qParams,
    // );

    var response = await RemoteServices.client
        .get(Uri.parse("${ApiConstants.baseUrl}$path"),
        headers: {
      "Content-Type": "application/json",
      'Authorization': 'Bearer $token'
    });

    debugPrint(response.body.toString());
    debugPrint(token);
    debugPrint("${ApiConstants.baseUrl}$path");
    debugPrint("delivery ${response.statusCode.toString()}");

    return response;
  }

  Future<http.Response> putRequest(
      String path, String body, bool isAuth) async {
    //  var token = "";

    var token = await Helper.getUserData(Constants.TOKEN);

    if (isAuth) {
      token = "Bearer $token";
    }

    var response = await RemoteServices.client
        .put(Uri.parse("${ApiConstants.baseUrl}$path"),
            headers: {
              'Authorization': '$token',
              "Content-Type": "application/json",
            },
            body: body);

    print(response.headers.toString());

    return response;
  }

  Future<http.Response> postRequest(
      String path, String body, bool isAuth) async {
    var token = "";
    if (isAuth) {
      var tokenValue = await Helper.getUserData(Constants.TOKEN);
      token = "Bearer $tokenValue";
    }

    print(token);

    var response = await RemoteServices.client
        .post(Uri.parse("${ApiConstants.baseUrl}$path"),
            headers: {
              'Authorization': token,
              "Content-Type": "application/json",
            },
            body: body);

    return response;
  }

}
