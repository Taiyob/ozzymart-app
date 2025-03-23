import 'dart:convert';
import 'dart:developer';

import 'package:ecomerce_ozzymart/controllers/cart_controller.dart';
import 'package:ecomerce_ozzymart/models/PaymentResponse.dart';
import 'package:ecomerce_ozzymart/models/ProductListResp.dart';
import 'package:ecomerce_ozzymart/screens/order_flow/payment_staus.dart';
import 'package:ecomerce_ozzymart/utils/Helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sslcommerz/model/SSLCAdditionalInitializer.dart';
import 'package:flutter_sslcommerz/model/SSLCCustomerInfoInitializer.dart';
import 'package:flutter_sslcommerz/model/SSLCSdkType.dart';
import 'package:flutter_sslcommerz/model/SSLCShipmentInfoInitializer.dart';
import 'package:flutter_sslcommerz/model/SSLCTransactionInfoModel.dart';
import 'package:flutter_sslcommerz/model/SSLCommerzInitialization.dart';
import 'package:flutter_sslcommerz/model/SSLCurrencyType.dart';
import 'package:flutter_sslcommerz/model/sslproductinitilizer/General.dart';
import 'package:flutter_sslcommerz/model/sslproductinitilizer/SSLCProductInitializer.dart';
import 'package:flutter_sslcommerz/sslcommerz.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:sn_progress_dialog/progress_dialog.dart';
import 'package:uuid/uuid.dart';

import '../repo/order_repo.dart';

class OrderController extends GetxController implements GetxService {
  final OrderRepo orderRepo;

  OrderController({required this.orderRepo});

  var mainProductList = List<Items>.empty(growable: true).obs;
  var isLoading = false.obs;
  var showError = false.obs;
  var errorText = "".obs;

  createOrder(BuildContext context) async {
    ProgressDialog pr = ProgressDialog(context: context);

    pr.show(hideValue:  true , msg: "Processing Order...", max: 100);

    var response = await orderRepo.createOrder();

    if (response.isSuccess == true) {
      isLoading.value = false;
      showError.value = false;
      // now get the order id
      // post for payment details

      processPayment(response.data.toString(), pr);

    } else {
      isLoading.value = false;
      showError.value = true;
      errorText.value = response.errors?.first.toString() ?? "Error Found";
      pr.close();
    }
  }

  replyPayment(Map<String, dynamic> paymentJson, String orderID,
      ProgressDialog pr) async {
    pr.show(hideValue:  true , msg: "Processing Order...", max: 100);
    paymentJson["orderId"] = orderID;

    var _body = json.encode(paymentJson);

    log("payment json -> $_body");

    var response = await orderRepo.processOrderPaymentRequest(paymentJson);

    if (response.isSuccess == true) {
      // isLoading.value = false;
      // showError.value = false;
      // now get the order id
      // post for payment details
      var paymentDetails = response.data;
      pr.close();
       //Get.find<CartController>().isAll.value = false ;
     //  Get.find<CartController>().cartItemList.value.clear();
      Get.off( const PaymentStatus());
    } else {
      pr.close();
      isLoading.value = false;
      showError.value = true;
      errorText.value = response.errors?.first.toString() ?? "Error Found";
      showCustomToast(response.errors.toString());
    }
  }

  processPayment(String orderID, ProgressDialog pr) async {

    log("orderID-> $orderID");
    log("orderID-> $orderID");
    var response = await orderRepo.processPayment(orderID);

    print(response.statusCode);


    if (response.isSuccess == true) {
      isLoading.value = false;
      showError.value = false;
      // now get the order id
      // post for payment details
      var paymentDetails = response.data;

      if (paymentDetails != null) {
        pr.close();
        sslCommerzCustomizedCall(paymentDetails, orderID, pr);
      }
    } else {
      isLoading.value = false;
      showError.value = true;
      errorText.value = "Something went Wrong";//response.errors?.first.toString() ?? "Error Found";
      pr.close();
    }
  }

  Future<void> sslCommerzCustomizedCall(
      PaymentData paymentData, String orderID, ProgressDialog pr) async {



    Sslcommerz sslcommerz = Sslcommerz(
        initializer: SSLCommerzInitialization(
            //Use the ipn if you have valid one, or it will fail the transaction.
            ipn_url: paymentData.ipnUrl,
             // multi_card_name: formData['multicard'],
            currency: SSLCurrencyType.BDT,
            product_category: "Food",
            sdkType: SSLCSdkType.TESTBOX,
            store_id: 'ozzym63172c2dbb3fe',
            store_passwd: 'ozzym63172c2dbb3fe@ssl',
            total_amount: paymentData.totalAmount?.toDouble() ?? 0,
            tran_id: paymentData.tranId.toString()
        ));
    sslcommerz
        // .addEMITransactionInitializer(
        // sslcemiTransactionInitializer: SSLCEMITransactionInitializer(
        //     emi_options: 1, emi_max_list_options: 3, emi_selected_inst: 2))

        .addCustomerInfoInitializer(
            customerInfoInitializer: SSLCCustomerInfoInitializer(
                customerState: paymentData.cusState ?? "",
                customerName: paymentData.cusName ?? "",
                customerEmail: paymentData.cusEmail ?? "",
                customerAddress1: paymentData.cusAdd1 ?? "",
                customerCity: paymentData.cusCity ?? "",
                customerPostCode: paymentData.cusPostcode ?? "",
                customerCountry: paymentData.cusCountry ?? "",
                customerPhone: paymentData.cusPhone ?? ""))
        .addProductInitializer(
            sslcProductInitializer:
                // ***** ssl product initializer for general product STARTS*****
                SSLCProductInitializer(
                    productName: paymentData.productName ?? "",
                    productCategory: paymentData.productCategory ?? "",
                    general: General(
                        general: "General Purpose",
                        productProfile: paymentData.productProfile ?? ""))
            // ***** ssl product initializer for general product ENDS*****

            // ***** ssl product initializer for non physical goods STARTS *****
            // SSLCProductInitializer.WithNonPhysicalGoodsProfile(
            //     productName:
            //   "productName",
            //   productCategory:
            //   "productCategory",
            //   nonPhysicalGoods:
            //   NonPhysicalGoods(
            //      productProfile:
            //       "Product profile",
            //     nonPhysicalGoods:
            //     "non physical good"
            //       ))
            // ***** ssl product initializer for non physical goods ENDS *****

            // ***** ssl product initialization for travel vertices STARTS *****
            //       SSLCProductInitializer.WithTravelVerticalProfile(
            //          productName:
            //         "productName",
            //         productCategory:
            //         "productCategory",
            //         travelVertical:
            //         TravelVertical(
            //               productProfile: "productProfile",
            //               hotelName: "hotelName",
            //               lengthOfStay: "lengthOfStay",
            //               checkInTime: "checkInTime",
            //               hotelCity: "hotelCity"
            //             )
            //       )
            // ***** ssl product initialization for travel vertices ENDS *****

            // ***** ssl product initialization for physical goods STARTS *****

            // SSLCProductInitializer.WithPhysicalGoodsProfile(
            //     productName: "productName",
            //     productCategory: "productCategory",
            //     physicalGoods: PhysicalGoods(
            //         productProfile: "Product profile",
            //         physicalGoods: "non physical good"))

            // ***** ssl product initialization for physical goods ENDS *****

            // ***** ssl product initialization for telecom vertice STARTS *****
            // SSLCProductInitializer.WithTelecomVerticalProfile(
            //     productName: "productName",
            //     productCategory: "productCategory",
            //     telecomVertical: TelecomVertical(
            //         productProfile: "productProfile",
            //         productType: "productType",
            //         topUpNumber: "topUpNumber",
            //         countryTopUp: "countryTopUp"))
            // ***** ssl product initialization for telecom vertice ENDS *****
            )
        .addAdditionalInitializer(
            sslcAdditionalInitializer: SSLCAdditionalInitializer(
                valueA: paymentData.valueA ?? "",
                valueB: paymentData.valueB ?? "",
                valueC: paymentData.valueC ?? "",
                valueD: paymentData.valueD ?? ""));

    var result = await sslcommerz.payNow();

    if (result is PlatformException) {
      print("the response is: $result code: ${result.status}");

    } else {

      SSLCTransactionInfoModel model = result;

      log("SSL Payment REPSONSE ->  ${result.toJson()}");



      var data = model.toJson();
      data["orderId"] = orderID;
      log(json.encode(data));
      pr.close();
      replyPayment(data, orderID, pr);

      // Fluttertoast.showToast(
      //     msg: "Transaction successful: Amount ${model.amount} TK",
      //     toastLength: Toast.LENGTH_SHORT,
      //     gravity: ToastGravity.CENTER,
      //     timeInSecForIosWeb: 1,
      //     backgroundColor: Colors.black,
      //     textColor: Colors.white,
      //     fontSize: 16.0);
    }
  }

// userLogin(String email, String password) async {
//   isLoading.value = true;
//   var response = await orderRepo.userLogin(email, password);
//
//   if (response.isSuccess == true) {
//     isLoading.value = false;
//     /*
//      user found
//      */
//     showError.value = true;
//     // errorText.value = "User Found !!!";
//     var token = response.data?.token?.accessToken.toString();
//     Helper.saveUserData(Constants.TOKEN, token.toString());
//     Helper.saveUserData(Constants.USERID, "fcc42aa6-97f8-4164-0e99-08dacada4cff");
//     Get.to(HomePage());
//   } else {
//     /*
//      user not found
//      */
//     isLoading.value = false;
//     showError.value = true;
//     if (response.errors?.isNotEmpty == true) {
//       errorText.value = response.errors?.first.toString() ?? "Error Found";
//     }
//     // 500 -> user not found
//     // 406 -> email OR  password  wrong
//
//     else {
//       errorText.value =
//           "Api Error Found with Status Code ${response.statusCode}";
//     }
//   }
// }
}
