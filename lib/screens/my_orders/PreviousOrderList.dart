import 'package:ecomerce_ozzymart/controllers/previous_order_controller.dart';
import 'package:ecomerce_ozzymart/models/PreviousOrderResp.dart';
import 'package:ecomerce_ozzymart/screens/my_orders/PreviousOrderDetails.dart';
import 'package:ecomerce_ozzymart/utils/Helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../common/CircularProgress.dart';

class PreviousOrderList extends StatelessWidget {
  PreviousOrderList({Key? key}) : super(key: key);

  var previousOrderController = Get.find<PreviousAddressController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(

            title: const Text(
              "Order History",
              style: TextStyle(color: Colors.deepOrange),
            ),
            leading: IconButton(
              color: Colors.deepOrange,
              icon: const Icon(Icons.arrow_back_ios),
              iconSize: 22.0,
              onPressed: () {
                Get.back();
              },
            ),
            actions: <Widget>[
              IconButton(
                icon: const Icon(
                  Icons.share,
                  color: Colors.deepOrange,
                ),
                onPressed: () {
                  // do something
                },
              )
            ]),
        body: Obx(() {
          return Padding(
              padding: const EdgeInsets.all(0.0),
              child: Container(
                color: Colors.white,
                child: previousOrderController.isLoading.value
                    ? Center(
                        child: CircularProgress(),
                      )
                    : ListView.builder(
                        itemCount:
                            previousOrderController.previousOrderList.length,
                        padding: const EdgeInsets.all(4),
                        itemBuilder: (context, index) => orderItem(context ,previousOrderController.previousOrderList[index] ),
                      ),
              ));
        }));
  }
  
  
}

Widget orderItem(BuildContext context, PreviousOrderItem item){
  
  return InkWell(
    onTap: (){
     // print("object -> ${item.id.toString()}");
      //showCustomToast(item.id.toString());
      Get.to(PreviousOrderDetails(orderID: item.id.toString()));
    },
    child: SizedBox(
      width: MediaQuery.of(context).size.width - 50,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              Row(
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: MediaQuery.of(context).size.width - 100,
                        child:   Text("${item.orderNo.toString()}" , style: const TextStyle(color: Colors.black ,fontSize: 11),),
                      ) ,
                      Text("Order Placed On ${item.orderDate}" , style: const TextStyle(color: Colors.black ,fontSize: 10),),
                    ],
                  ),
                  const Spacer(),
                  Column(
                    children:  [

                      item.paymentStatus?.toInt() == 1  ?  const Text("Paid" , style: TextStyle(color: Colors.deepOrange ,fontSize: 14),)
                          :  const Text("Unpaid" , style: TextStyle(color: Colors.deepOrangeAccent ,fontSize: 14),),


                    ],
                  )


                ],
              ),
             const SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Text("Total Item : ${item.totalItem?.toInt()}" ,
                    style: const TextStyle(color: Colors.black ,fontSize: 12),),
                  const Spacer(),
                  Text("Total Amount : ${item.totalAmount?.toDouble()}" , style: const TextStyle(color: Colors.black ,fontSize: 13),)

                ],
              )
            ],
          ),
        ),
      )
    ),
  );
}
