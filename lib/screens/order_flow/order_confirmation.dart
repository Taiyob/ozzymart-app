import 'package:ecomerce_ozzymart/controllers/ProfileController.dart';
import 'package:ecomerce_ozzymart/controllers/delivery_addres_controllers.dart';
import 'package:ecomerce_ozzymart/controllers/order_controller.dart';
import 'package:ecomerce_ozzymart/generated/assets.dart';
import 'package:ecomerce_ozzymart/screens/order_flow/add_new_address.dart';
import 'package:ecomerce_ozzymart/screens/order_flow/delivery_address.dart';
import 'package:ecomerce_ozzymart/screens/order_flow/payment_staus.dart';
import 'package:ecomerce_ozzymart/utils/Helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sslcommerz/model/SSLCSdkType.dart';
import 'package:flutter_sslcommerz/model/SSLCommerzInitialization.dart';
import 'package:flutter_sslcommerz/model/SSLCurrencyType.dart';
import 'package:flutter_sslcommerz/sslcommerz.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:uuid/uuid.dart';

import '../../controllers/cart_controller.dart';
import '../../models/CartListItems.dart';
import '../bottom_sheets/BottomSheets.dart';
import '../components/cart_widget.dart';
import '../home/tabs/cart_screen.dart';

class OrderConfirmation extends StatefulWidget {
  OrderConfirmation({Key? key}) : super(key: key);

  @override
  State<OrderConfirmation> createState() => _OrderConfirmationState();
}

class _OrderConfirmationState extends State<OrderConfirmation> {
  var con = Get.find<CartController>();

  var addressController = Get.find<DeliveryAddressController>();
  var profileController = Get.find<ProfileController>();
  CartListItems? profileData = null ;

  @override
  void initState() {
    super.initState();
    getData();
  }

   Future<void> getData() async {
   var da = await  profileController.getProfile();
   profileData = da ;
   setState(() {

   });
   }
  @override
  Widget build(BuildContext context) {
    //  con.getCallCartsOnline();
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: const Text(
          "Order Confirmation",
          style: TextStyle(color: Colors.black),
        ),
      ),
      backgroundColor: const Color(0xffF2F2F2),
      body: Obx(() {
        return SafeArea(
          child: Stack(
            children: [
              SingleChildScrollView(
                child: Column(
                  children: [
                    Card(
                      color: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4)),
                      margin: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SvgPicture.asset(Assets.iconsLocation,
                                width: 15,
                                height: 15,
                                color: Colors.black,
                                semanticsLabel: 'arrow'),
                            const SizedBox(
                              width: 10,
                            ),
                            Expanded(
                              child: InkWell(
                                onTap: () {
                                  Get.to(  DeliveryAddress());
                                },
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children:  [
                                     Text(
                                      profileData != null  ? "${profileData?.data?.firstName ?? ""} ${profileData?.data?.lastName ?? ""}" : "",
                                      style: const TextStyle(
                                        fontWeight: FontWeight.normal,
                                        fontSize: 14,
                                        color: Colors.black,
                                      ),
                                    ),
                                    const Text(
                                      "",
                                      style: TextStyle(
                                        fontWeight: FontWeight.normal,
                                        fontSize: 14,
                                        color: Color(0xff7b7b7b),
                                      ),
                                    ),
                                    Text(
                                      "${addressController.defaultAddressItem.value?.addressLine ?? ""} ,"
                                          " ${addressController.defaultAddressItem.value?.postOffice ?? ""} ,"
                                          "${addressController.defaultAddressItem.value?.policeStation ?? ""} , "
                                          "${addressController.defaultAddressItem.value?.district ?? ""} ,"
                                          " ${addressController.defaultAddressItem.value?.division ?? ""} ,"
                                          " ${addressController.defaultAddressItem.value?.country ?? ""}",
                                      maxLines: 15,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.normal,
                                        fontSize: 14,
                                        color: Color(0xff7b7b7b),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    // Card(
                    //   color: Colors.white,
                    //   elevation: 0,
                    //   shape: RoundedRectangleBorder(
                    //       borderRadius: BorderRadius.circular(4)),
                    //   margin: const EdgeInsets.symmetric(
                    //     horizontal: 16,
                    //   ),
                    //   child: Padding(
                    //     padding: const EdgeInsets.all(8.0),
                    //     child: Row(
                    //       mainAxisAlignment: MainAxisAlignment.start,
                    //       crossAxisAlignment: CrossAxisAlignment.center,
                    //       children: [
                    //         SvgPicture.asset(Assets.iconsHandIcon,
                    //             width: 15,
                    //             height: 15,
                    //             color: Colors.black,
                    //             semanticsLabel: 'arrow'),
                    //         const SizedBox(
                    //           width: 10,
                    //         ),
                    //         const Text(
                    //           "Select Payment Method",
                    //           style: TextStyle(
                    //             fontWeight: FontWeight.normal,
                    //             fontSize: 14,
                    //             color: Color(0xff1F72D1),
                    //           ),
                    //         ),
                    //         const Spacer(),
                    //         SvgPicture.asset(Assets.iconsForwardIcon,
                    //             width: 15,
                    //             height: 15,
                    //             color: const Color(0XFF3E3E3E),
                    //             semanticsLabel: 'arrow'),
                    //       ],
                    //     ),
                    //   ),
                    // ),
                    Card(
                      color: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4)),
                      margin: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  const Text(
                                    "Your Orders",
                                    style: TextStyle(
                                      fontWeight: FontWeight.normal,
                                      fontSize: 14,
                                      color: Color(0xff000000),
                                    ),
                                  ),
                                  const Spacer(),
                                  SvgPicture.asset(Assets.iconsEditIcon,
                                      width: 15,
                                      height: 15,
                                      color: const Color(0XFF3E3E3E),
                                      semanticsLabel: 'arrow'),
                                ],
                              ),
                            ),
                            ListView(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              children: [
                                if (con.isLoading.value) ...[
                                  const SizedBox(
                                    height: 250,
                                    child: Center(
                                      child: CircularProgressIndicator(),
                                    ),
                                  )
                                ] else if (con.onlineCartItemList.isEmpty &&
                                    !con.isLoading.value) ...[
                                  emptyCartWidget()
                                ] else ...[
                                  ListView.builder(
                                      shrinkWrap: true,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemCount: con.cartItemList.length,
                                      padding: const EdgeInsets.all(4),
                                      itemBuilder: (context, index) =>
                                          LimitedBox(
                                              maxWidth: MediaQuery.of(context)
                                                  .size
                                                  .width,
                                              child: cartItem(con, index,
                                                  con.cartItemList[index],
                                                  isReadOnly: true)))
                                ],
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    Card(
                      color: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4)),
                      margin: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Summary",
                              style: TextStyle(
                                fontWeight: FontWeight.normal,
                                fontSize: 14,
                                color: Color(0xff000000),
                              ),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children:  [
                                const Text(
                                  "Total items cost",
                                  style: TextStyle(
                                    fontWeight: FontWeight.normal,
                                    fontSize: 14,
                                    color: Color(0xff000000),
                                  ),
                                ),
                                const Spacer(),
                                const Text(
                                  "BDT",
                                  style: TextStyle(
                                    fontWeight: FontWeight.normal,
                                    fontSize: 14,
                                    color: Color(0xff000000),
                                  ),
                                ),
                                const SizedBox(
                                  width: 4,
                                ),
                                Text(
                                  con.totalAmount.value.toString(),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.normal,
                                    fontSize: 14,
                                    color: Color(0xff000000),
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              height: 1,
                              color: const Color(0xffE8E8E8),
                              margin: const EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 0),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SvgPicture.asset(Assets.iconsSavedIcon,
                                    width: 15,
                                    height: 15,
                                    color: const Color(0XFFF26D25),
                                    semanticsLabel: 'arrow'),
                                const SizedBox(
                                  width: 4,
                                ),
                                const Text(
                                  "Saved",
                                  style: TextStyle(
                                    fontWeight: FontWeight.normal,
                                    fontSize: 14,
                                    color: Color(0XFFF26D25),
                                  ),
                                ),
                                const Spacer(),
                                const Text(
                                  "BDT",
                                  style: TextStyle(
                                    fontWeight: FontWeight.normal,
                                    fontSize: 14,
                                    color: Color(0XFFF26D25),
                                  ),
                                ),
                                const SizedBox(
                                  width: 4,
                                ),
                                const Text(
                                  "24.00",
                                  style: TextStyle(
                                    fontWeight: FontWeight.normal,
                                    fontSize: 14,
                                    color: Color(0XFFF26D25),
                                  ),
                                ),
                                const SizedBox(
                                  width: 4,
                                ),
                                SvgPicture.asset(Assets.iconsOrangeForward,
                                    width: 15,
                                    height: 15,
                                    color: const Color(0XFFF26D25),
                                    semanticsLabel: 'arrow'),
                              ],
                            ),
                            Container(
                              height: 1,
                              color: const Color(0xffE8E8E8),
                              margin: const EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 0),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                const Text(
                                  "Promo Code",
                                  style: TextStyle(
                                    fontWeight: FontWeight.normal,
                                    fontSize: 14,
                                    color: Color(0XFF000000),
                                  ),
                                ),
                                const Spacer(),
                                InkWell(
                                  onTap: () {
                                    addCouponModal(context);
                                  },
                                  child: const Text(
                                    "Enter code here",
                                    style: TextStyle(
                                      fontWeight: FontWeight.normal,
                                      fontSize: 14,
                                      color: Color(0XFF000000),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  width: 4,
                                ),
                                SvgPicture.asset(Assets.iconsOrangeForward,
                                    width: 15,
                                    height: 15,
                                    color: const Color(0XFF000000),
                                    semanticsLabel: 'arrow'),
                              ],
                            ),
                            Container(
                              height: 1,
                              color: const Color(0xffE8E8E8),
                              margin: const EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 0),
                            ),
                             // here is const Row, where I cut const.........
                             Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "Delivery",
                                  style: TextStyle(
                                    fontWeight: FontWeight.normal,
                                    fontSize: 14,
                                    color: Color(0xff000000),
                                  ),
                                ),
                                Spacer(),
                                Text(
                                  "BDT",
                                  style: TextStyle(
                                    fontWeight: FontWeight.normal,
                                    fontSize: 14,
                                    color: Color(0xff000000),
                                  ),
                                ),
                                SizedBox(
                                  width: 4,
                                ),
                                Text(
                                  "0.00",
                                  style: TextStyle(
                                    fontWeight: FontWeight.normal,
                                    fontSize: 14,
                                    color: Color(0xff000000),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 12),
                      padding: const EdgeInsets.all(8),
                      width: MediaQuery.of(context).size.width,
                      child: Row(
                        children: [
                          Expanded(
                            child: RichText(
                              text: const TextSpan(
                                text:
                                    "Upon clicking 'Place Order', confirmed i have read and acknowledge.",
                                style: TextStyle(
                                  fontWeight: FontWeight.normal,
                                  fontSize: 14,
                                  color: Color(0xff7b7b7b),
                                ),
                                children: <TextSpan>[
                                  TextSpan(
                                      text: 'All terms and policies.',
                                      style: TextStyle(
                                        fontWeight: FontWeight.normal,
                                        fontSize: 14,
                                        color: Color(0xff75B6FF),
                                      )),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 50,
                    )
                  ],
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: SizedBox(
                  height: 100,
                  child: Card(
                    color: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(0)),
                    margin: const EdgeInsets.all(0),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children:  [
                              const Text(
                                "Total",
                                style: TextStyle(
                                  fontWeight: FontWeight.normal,
                                  fontSize: 14,
                                  color: Color(0xff000000),
                                ),
                              ),
                              const Spacer(),
                              const Text(
                                "BDT",
                                style: TextStyle(
                                  fontWeight: FontWeight.normal,
                                  fontSize: 14,
                                  color: Color(0xff000000),
                                ),
                              ),
                              const SizedBox(
                                width: 4,
                              ),
                              Text(
                                "${con.totalAmount.value}",
                                style: const TextStyle(
                                  fontWeight: FontWeight.normal,
                                  fontSize: 14,
                                  color: Color(0xff000000),
                                ),
                              ),
                            ],
                          ),
                          Container(
                            height: 51.0,
                            margin: const EdgeInsets.symmetric(
                                horizontal: 16.0, vertical: 4),
                            child: TextButton(
                              onPressed: () {
                                // Get.to(const PaymentStatus());
                                if(addressController.defaultAddressItem.value == null){

                                  showCustomToast("Please Add a valid delivery Address.");
                                  Get.to(DeliveryAddress());

                                }else {
                                  Get.find<OrderController>().createOrder(context);
                                }

                              },
                              child: Ink(
                                decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xffFF8A4A),
                                        Color(0xffD64B00)
                                      ],
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                    ),
                                    borderRadius: BorderRadius.circular(25.0)),
                                child: Container(
                                  constraints: const BoxConstraints(
                                      maxWidth: 300.0, minHeight: 50.0),
                                  alignment: Alignment.center,
                                  child: const Text(
                                    "Place Order",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        );
      }),
    );
  }

  Future<void> sslCommerzGeneralCall(double amount) async {
     var uuid = const Uuid();

    Sslcommerz sslcommerz = Sslcommerz(
        initializer: SSLCommerzInitialization(
          //Use the ipn if you have valid one, or it will fail the transaction.
          // ipn_url: "www.ipnurl.com",
          //  multi_card_name: formData['multicard'],
            currency: SSLCurrencyType.BDT,
            product_category: "ecom",
            sdkType: SSLCSdkType.TESTBOX,
            store_id: 'metac5c8299fbcbb15',
            store_passwd: 'metac5c8299fbcbb15@ssl',
            total_amount: amount,
            tran_id: "1231321321321312"));
    sslcommerz.payNow();
  }
}
