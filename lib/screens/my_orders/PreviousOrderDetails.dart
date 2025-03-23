import 'package:ecomerce_ozzymart/controllers/order_controller.dart';
import 'package:ecomerce_ozzymart/controllers/previous_order_controller.dart';
import 'package:ecomerce_ozzymart/models/PreviousOrderResp.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../components/cart_widget.dart';

class PreviousOrderDetails extends StatefulWidget {
  final String orderID;

  PreviousOrderDetails({Key? key, required this.orderID}) : super(key: key);

  @override
  State<PreviousOrderDetails> createState() => _PreviousOrderDetailsState();
}

class _PreviousOrderDetailsState extends State<PreviousOrderDetails> {
  var previousOrderController = Get.find<PreviousAddressController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            title: const Text(
              "Order Details",
              style: TextStyle(color: Colors.deepOrange),
            ),
            leading: IconButton(
              color: Colors.deepOrange,
              icon: const Icon(Icons.arrow_back_ios),
              iconSize: 22.0,
              onPressed: () {
                Get.back();
              },
            )),
        body: Obx(() {
          return Padding(
              padding: const EdgeInsets.all(0.0),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Shipping Details",
                            style: TextStyle(fontSize: 15,
                                color: Colors.grey),),
                          const SizedBox(height: 6,),
                          Text(previousOrderController.oldOrderDetails.value?.shippedByName.toString() ?? "",
                            style: const TextStyle(fontSize: 12,
                                color: Colors.black),),
                          const SizedBox(height: 4,),
                           Text(previousOrderController.oldOrderDetails.value?.shippedByPhone.toString() ?? "",
                            style: const TextStyle(fontSize: 12,
                                color: Colors.black),),
                          SizedBox(
                            width: MediaQuery
                                .of(context)
                                .size
                                .width - 24,
                            child:  Text(
                              "You Will Receive This ${previousOrderController.oldOrderDetails.value?.estimatedDeliveryTime.toString()}",
                              style: const TextStyle(
                                  fontSize: 12, color: Colors.grey),),
                          ),
                          const SizedBox(height: 12,),
                        ],
                      ),
                    ),
                    Container(
                      color: const Color(0xffd4d4d4),
                      height: 5,
                      width: MediaQuery
                          .of(context)
                          .size
                          .width,
                    ),

                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8 , vertical: 4),
                      child: Text("Order Items",
                        style: TextStyle(fontSize: 15,
                            color: Colors.grey),),
                    ),
                    const SizedBox(height: 8,),
                    ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: previousOrderController.oldOrderDetails.value?.products?.length ?? 0 ,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        itemBuilder: (context, index) =>
                            LimitedBox(
                                maxWidth: MediaQuery
                                    .of(context)
                                    .size
                                    .width,
                                child: oldCartItem(index, previousOrderController.oldOrderDetails.value?.products![index]))),
                    const SizedBox(height: 12,),
                    Container(
                      color: const Color(0xffd4d4d4),
                      height: 5,
                      width: MediaQuery
                          .of(context)
                          .size
                          .width,
                    ),
                 Padding(
                   padding: const EdgeInsets.all(8.0),
                   child: Column(
                     children: [
                       Row(
                         children: const [
                           Text("Subtotal",
                             style: TextStyle(fontSize: 12,
                                 color: Colors.grey),),
                           Spacer(),
                           Text("124",
                             style: TextStyle(fontSize: 14,
                                 color: Colors.black),),
                         ],
                       ),
                       Row(
                         children: const [
                           Text("Delivery Fee",
                             style: TextStyle(fontSize: 12,
                                 color: Colors.grey),),
                           Spacer(),
                           Text("124",
                             style: TextStyle(fontSize: 14,
                                 color: Colors.black),),
                         ],
                       ),
                       Row(
                         children: const [
                           Text("Discounts",
                             style: TextStyle(fontSize: 12,
                                 color: Colors.grey),),
                           Spacer(),
                           Text("124",
                             style: TextStyle(fontSize: 15,
                                 color: Colors.black),),
                         ],
                       ),
                       const SizedBox(height: 5,),
                       Row(
                         children: const [

                           Spacer(),
                           Text("Total:",
                             style: TextStyle(fontSize: 12,
                                 color: Colors.black),),
                           Text(" 1244.00",
                             style: TextStyle(fontSize: 14,
                                 color: Colors.orange),),
                         ],
                       )

                     ],
                   ),
                 )
                  ],
                ),
              ));
        }));
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // executes after build
      print("object -> ${widget.orderID.toString()}");
      Get.find<PreviousAddressController>().getMyPreviousOrderDetails(
          widget.orderID);
    });

    super.initState();
  }

}



