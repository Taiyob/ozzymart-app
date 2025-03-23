//import 'dart:ffi';

import 'package:ecomerce_ozzymart/models/AddressResp.dart';
import 'package:ecomerce_ozzymart/repo/auth_repo.dart';
import 'package:ecomerce_ozzymart/screens/auth/login/login.dart';
import 'package:ecomerce_ozzymart/screens/home/home_page.dart';
import 'package:ecomerce_ozzymart/services/api_const.dart';
import 'package:ecomerce_ozzymart/utils/Helper.dart';
import 'package:ecomerce_ozzymart/utils/SharedPref.dart';
import 'package:get/get.dart';

class AuthController extends GetxController implements GetxService {
  final AuthRepo authRepo;

  AuthController({required this.authRepo});

  var selectedValue = "";

  List<AddressItem> _countryList = [];

  List<AddressItem> get countryList => _countryList;

  List<AddressItem> _divisionList = [];

  List<AddressItem> get divisionList => _divisionList;

  List<AddressItem> _districtList = [];

  List<AddressItem> get districtList => _districtList;

  List<AddressItem> _policeStationList = [];

  List<AddressItem> get policeStationList => _policeStationList;

  bool _isUserLoggedIn = false ;

  bool  get isUserLoggedIn => _isUserLoggedIn;

  var isLoading = false.obs;
  var showError = false.obs;
  var errorText = "".obs;

  userLogin(String email, String password) async {
    isLoading.value = true;
    var response = await authRepo.userLogin(email, password);

    if (response.isSuccess == true) {
      /*
       user found
       */
      showError.value = true;
      // errorText.value = "User Found !!!";
      var token = response.data?.token?.accessToken.toString();
      print("token => $token");
      Helper.saveUserData(Constants.TOKEN, token ?? "");

      Future.delayed(const Duration(seconds: 0), () {
        isLoading.value = false;
        Get.to(HomePage());
      });

    } else {
      /*
       user not found
       */
      isLoading.value = false;
      showError.value = true;
      if (response.errors?.isNotEmpty == true) {
        errorText.value = response.errors?.first.toString() ?? "Error Found";
      }
      // 500 -> user not found
      // 406 -> email OR  password  wrong

      else {
        errorText.value =
            "Api Error Found with Status Code ${response.statusCode}";
      }
    }
  }

  userRegister(
      String email,
      String password,
      String fname,
      String lname,
      String phone,
      String countryID,
      String divisionID,
      String disctrictID,
      String postOfficeID,
      String postOfficeName) async {
    isLoading.value = true;
    update();
    var response = await authRepo.userRegister(
        email,
        password,
        fname,
        lname,
        phone,
        countryID,
        divisionID,
        disctrictID,
        postOfficeID,
        postOfficeName);

    if (response.isSuccess == true) {
      /*
       user found
       */
      showError.value = false;
      // errorText.value = "User Found !!!";
      var token = response.data?.token?.accessToken.toString();
      print("token => $token");

      Future.delayed(const Duration(seconds: 0), () {
        isLoading.value = false;
        showCustomToast("User Registered Successfully, Please Login");
        Get.to(LoginScreen());
      });
    } else {
      /*
       user not found
       */
      isLoading.value = false;
      showError.value = true;
      if (response.errors?.isNotEmpty == true) {
        errorText.value = response.errors?.first.toString() ?? "Error Found";
        showCustomToast(errorText.value);
      }
      // 500 -> user not found
      // 406 -> email OR  password  wrong

      else {
        errorText.value =
            "Api Error Found with Status Code ${response.statusCode}";
        showCustomToast(errorText.value);
      }
    }
  }

  getCountries() async {
    var response = await authRepo.fetchCountries();

    if (response.isSuccess == true) {
      // showError.value = false;
      _countryList = response.data ?? [];
      print(_countryList);
      update();
      //    countryList.assignAll(countries ?? []);
    } else {
      if (response.errors?.isNotEmpty == true) {
        errorText.value = response.errors?.first.toString() ?? "Error Found";
      }
      // 500 -> user not found
      // 406 -> email OR  password  wrong
      else {
        errorText.value =
            "Api Error Found with Status Code ${response.statusCode}";
      }
    }
  }

  getDivisions(String countryList) async {
    isLoading.value = true;
    update();
    var response = await authRepo.fetchDivisions(countryList);

    if (response.isSuccess == true) {
      showError.value = false;
      isLoading.value = false;
      var countries = response.data;
      _divisionList = (countries ?? []);
      _districtList.clear();
      print(divisionList.toString());
      update();
    } else {
      isLoading.value = false;
      if (response.errors?.isNotEmpty == true) {
        errorText.value = response.errors?.first.toString() ?? "Error Found";
      }
      // 500 -> user not found
      // 406 -> email OR  password  wrong
      else {
        isLoading.value = false;
        errorText.value =
            "Api Error Found with Status Code ${response.statusCode}";
      }

      update();
    }
  }

  getDistricts(String divisionID) async {
    isLoading.value = true;
    update();
    var response = await authRepo.fetchDistricts(divisionID);

    if (response.isSuccess == true) {
      showError.value = false;
      isLoading.value = false;
      var countries = response.data;
      _districtList = (countries ?? []);
      update();
    } else {
      isLoading.value = false;
      if (response.errors?.isNotEmpty == true) {
        errorText.value = response.errors?.first.toString() ?? "Error Found";
      }
      // 500 -> user not found
      // 406 -> email OR  password  wrong
      else {
        isLoading.value = false;
        errorText.value =
            "Api Error Found with Status Code ${response.statusCode}";
      }
      update();
    }
  }
  Future<bool>  checkIfUserLogin() async {
    var userID = await Helper.getUserData(Constants.TOKEN);

    print("token --> $userID ");

    if(userID == null){
      _isUserLoggedIn = false  ;
    }else {
      _isUserLoggedIn = true ;
    }
    update();
   return isUserLoggedIn;

  }

  getPoliceStation(String districtID) async {
    isLoading.value = true;
    update();
    var response = await authRepo.fetchPoliceStation(districtID);

    if (response.isSuccess == true) {
      showError.value = false;
      var countries = response.data;
      isLoading.value = false;
      _policeStationList = (countries ?? []);
      update();
    } else {
      if (response.errors?.isNotEmpty == true) {
        errorText.value = response.errors?.first.toString() ?? "Error Found";
      }
      // 500 -> user not found
      // 406 -> email OR  password  wrong
      else {
        errorText.value =
            "Api Error Found with Status Code ${response.statusCode}";
      }
      update();
    }
  }

  void clearDistricts() {
    _districtList.clear();
    _districtList = [];
    update();
    clearPoliceStation();
  }

  void clearPoliceStation() {
    _policeStationList.clear();
    _policeStationList = [];
    update();
  }
}
