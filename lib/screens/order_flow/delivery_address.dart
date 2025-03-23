import 'package:ecomerce_ozzymart/controllers/auth_controller.dart';
import 'package:ecomerce_ozzymart/controllers/delivery_addres_controllers.dart';
import 'package:ecomerce_ozzymart/screens/order_flow/add_new_address.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../generated/assets.dart';
import '../../models/DeliveryListResp.dart';

class DeliveryAddress extends StatefulWidget {
  DeliveryAddress({Key? key}) : super(key: key);

  @override
  State<DeliveryAddress> createState() => _DeliveryAddressState();
}

class _DeliveryAddressState extends State<DeliveryAddress> {
  var deliveryController = Get.find<DeliveryAddressController>();


  @override
  void initState() {
    super.initState();
    deliveryController.getAllDeliveryAddress();
    Get.find<AuthController>().getCountries();

  }

  @override
  Widget build(BuildContext context) {

    return Obx(() {
      return Scaffold(
        backgroundColor: const Color(0xffF2F2F2),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(bottom: 100 , right: 20),
          child: FloatingActionButton(
            // isExtended: true,
            backgroundColor: Colors.deepOrangeAccent,
            onPressed: () {
              Get.to( AddNewAddress());
            },
            // isExtended: true,
            child: const Icon(Icons.add , color: Colors.white,),
          ),
        ),
        body: SafeArea(
          child: Stack(
            children: [
              ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: deliveryController.addressList.length,
                  padding: const EdgeInsets.all(4),
                  itemBuilder: (context, index) => LimitedBox(
                      maxWidth: MediaQuery.of(context).size.width,
                      child: deliveryCard(
                          index, deliveryController.addressList[index]))),
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  height: 51.0,
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4),
                  child: TextButton(
                    onPressed: () {
                      Get.back();
                    },
                    child: Ink(
                      decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xffFF8A4A), Color(0xffD64B00)],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                          borderRadius: BorderRadius.circular(25.0)),
                      child: Container(
                        constraints: const BoxConstraints(
                            maxWidth: 300.0, minHeight: 50.0),
                        alignment: Alignment.center,
                        child: const Text(
                          "Proceed",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      );
    });
  }
}

Row deliveryCard(int index, DeliveryAddressItem item) {
  return Row(
    children: [
      Checkbox(
        value: Get.find<DeliveryAddressController>()
            .isDefaultAddress(item.id.toString()),
        onChanged: (bool? value) {
          if (value == true) {
            Get.find<DeliveryAddressController>()
                .assignDefaultAddress(item.id.toString());
            Get.find<DeliveryAddressController>().addressList.refresh();
          }
          print(value);
        },
      ),
      Expanded(
        child: Card(
          color: Colors.white,
          elevation: 0,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Padding(
            padding: const EdgeInsets.all(0.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Get.find<DeliveryAddressController>()
                        .isDefaultAddress(item.id.toString())
                    ? SizedBox(
                        height: 30,
                        width: 60,
                        child: Card(
                          color: const Color(0xffFFEDE4),
                          margin: const EdgeInsets.all(0),
                          shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(12),
                          )),
                          child: Container(
                            alignment: Alignment.center,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                            ),
                            child: const Text(
                              'Default',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xffF26D25),
                              ),
                            ),
                          ),
                        ),
                      )
                    : Container(),
                Container(
                  padding: const EdgeInsets.all(8),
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
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Row(
                            //   mainAxisAlignment: MainAxisAlignment.start,
                            //   children: [
                            //     Text(
                            //       "",
                            //       style: TextStyle(
                            //         fontWeight: FontWeight.normal,
                            //         fontSize: 14,
                            //         color: Colors.black,
                            //       ),
                            //     ),
                            //     Text(
                            //       " , ",
                            //       style: TextStyle(
                            //         fontWeight: FontWeight.normal,
                            //         fontSize: 14,
                            //         color: Color(0xff7b7b7b),
                            //       ),
                            //     ),
                            //     Text(
                            //       "+09723798733",
                            //       style: TextStyle(
                            //         fontWeight: FontWeight.normal,
                            //         fontSize: 14,
                            //         color: Color(0xff7b7b7b),
                            //       ),
                            //     ),
                            //   ],
                            // ),
                            Text(
                              "${item.addressLine}  , ${item.postOffice} ,${item.policeStation} , ${item.district} , ${item.division} , ${item.country}",
                              maxLines: 15,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.normal,
                                fontSize: 14,
                                color: Color(0xff7b7b7b),
                              ),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            const Text(
                              "Edit",
                              style: TextStyle(
                                fontWeight: FontWeight.normal,
                                fontSize: 14,
                                color: Colors.blue,
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ],
  );
}
