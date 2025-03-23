import 'package:ecomerce_ozzymart/repo/Address_repo.dart';
import 'package:ecomerce_ozzymart/screens/order_flow/delivery_address.dart';
import 'package:ecomerce_ozzymart/services/api_const.dart';
import 'package:ecomerce_ozzymart/utils/SharedPref.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../models/DeliveryListResp.dart';
import '../utils/Helper.dart';

class DeliveryAddressController extends GetxController implements GetxService {
  final DeliveryAddressRepo addressRepo;

  DeliveryAddressController({required this.addressRepo});

  var defaultAdresID = "";

  @override
  void onInit() async {
    super.onInit();
    defaultAdresID = await Helper.getUserData(Constants.addressDefaultID).toString();
  }

  var addressList = List<DeliveryAddressItem>.empty(growable: true).obs;
  var productResp = "".obs;

 bool  get loading => _Loading;

  bool _Loading = false ;

  final Rx<DeliveryAddressItem?> defaultAddressItem = (null as DeliveryAddressItem?).obs;
  var isLoading = false.obs;


  var showError = false.obs;
  var errorText = "".obs;

  getAllDeliveryAddress() async {
    isLoading.value = true;
    var userID = await Helper.getUserData(Constants.USERID);
    var response = await addressRepo.fetchAllDeliveryAddress(userID.toString());

    if (response.isSuccess == true && response.statusCode == 200) {
      isLoading.value = false;
      showError.value = false;

      var items = response.data;
      if (items != null) {
        addressList.clear();
        addressList.assignAll(items);
        checkDefaultAddress();
      }
    } else {
      isLoading.value = false;
      showError.value = true;
      if (response.errors?.isNotEmpty == true) {
        errorText.value = response.errors?.first.toString() ?? "Error Found";
      } else {
        errorText.value =
            "Api Error Found with Status Code ${response.statusCode}";
      }
    }
  }

  isDefaultAddress(String id) {
    var defaultAddressID = defaultAdresID;

    return defaultAddressID == id;
  }

  assignDefaultAddress(String addressID) async {
    debugPrint("saving new default address $addressID");
    defaultAdresID = addressID;

    Helper.saveUserData(Constants.addressDefaultID, addressID.toString());

    for (var item in addressList) {
      if (item.id == addressID) {
        defaultAddressItem(item);
        break;
      }
    }
  }

  checkDefaultAddress() async {
    var defaultAddressID = await Helper.getUserData(Constants.addressDefaultID);
    if (defaultAddressID == null) {
      // assign 1st one as default address
      if (addressList.isNotEmpty) {
        Helper.saveUserData(
            Constants.addressDefaultID, addressList.first.id.toString());
      }
    } else {
      var found = false;

      // loop through the item
      // find id exist or not
      for (var item in addressList) {
        if (item.id == defaultAddressID) {
          found = true;
          defaultAddressItem(item);

          break;
        }
      }

      if (!found && addressList.isNotEmpty) {
        // no id found here so making 1st item the default item
        Helper.saveUserData(
            Constants.addressDefaultID, addressList.first.id.toString());
      }
    }
  }

  addNewAddress(String body) async {
   _Loading = true  ;
    update();

    var response = await addressRepo.createAddress(body);

    if (response.isSuccess == true) {


      Future.delayed(const Duration(seconds: 0), () {
        _Loading = false;
        update();
        showCustomToast("Address Created.");
        getAllDeliveryAddress();
        Get.back();
      });
    } else {
      /*
       user not found
       */
      _Loading = false;

      if (response.errors?.isNotEmpty == true) {
        errorText.value = response.errors?.first.toString() ?? "Error Found";
        showCustomToast(errorText.value);
      }
      // 500 -> user not found
      // 406 -> email OR  password  wrong

      else {
        errorText.value = "Api Error Found with Status Code ${response.statusCode}";
        showCustomToast(errorText.value);
    }

      update();
    }
  }
}
