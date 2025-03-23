import 'package:ecomerce_ozzymart/controllers/cart_controller.dart';
import 'package:ecomerce_ozzymart/screens/common/gridTilesProducts.dart';
import 'package:ecomerce_ozzymart/screens/components/cart_widget.dart';
import 'package:ecomerce_ozzymart/screens/order_flow/order_confirmation.dart';
import 'package:ecomerce_ozzymart/utils/Helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';

import '../../../controllers/delivery_addres_controllers.dart';

class CartScreen extends StatelessWidget {
  CartScreen({Key? key}) : super(key: key);

  var con = Get.find<CartController>();
  var deliveryController = Get.find<DeliveryAddressController>();

  @override
  Widget build(BuildContext context) {
    con.getCallCartsOnline();
    deliveryController.getAllDeliveryAddress();


    return SafeArea(
      child:  Obx(() {
        return Scaffold(
          appBar: PreferredSize(
              preferredSize: const Size.fromHeight(50),
              child: cartAppBar(context, con)),
          body: Container(
            decoration: const BoxDecoration(color: Colors.white),
            margin: const EdgeInsets.all(0.0),
            child: Container(
              color: const Color(0xFFF2F2F2),
              height: MediaQuery
                  .of(context)
                  .size
                  .height,
              width: MediaQuery
                  .of(context)
                  .size
                  .width,
              child: Stack(
                children: [
                  ListView(
                    children: [
                      if (con.isLoading.value) ...[
                        Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            elevation: 2,
                            margin: const EdgeInsets.all(16),
                            child: const SizedBox(
                              height: 250,
                              child: Center(
                                child: CircularProgressIndicator(),
                              ),
                            ))
                      ] else
                        if (con.onlineCartItemList.isEmpty &&
                            !con.isLoading.value) ...[
                          Card(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              elevation: 2,
                              margin: const EdgeInsets.all(16),
                              child: emptyCartWidget())
                        ] else
                          ...[
                            Card(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              elevation: 2,
                              margin: const EdgeInsets.all(16),
                              child: ListView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: con.onlineCartItemList.length,
                                  padding: const EdgeInsets.all(4),
                                  itemBuilder: (context, index) =>
                                      LimitedBox(
                                          maxWidth: MediaQuery
                                              .of(context)
                                              .size
                                              .width,
                                          child: cartItem(con, index,
                                              con.onlineCartItemList[index]))),
                            )
                          ],
                      const Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 8.0),
                        child: Text("More To Love"),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 0.0),
                        child: MasonryGridView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                            const SliverSimpleGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2),
                            itemCount: 0,
                            shrinkWrap: true,
                            itemBuilder: (context, index) =>
                                LimitedBox(
                                    maxWidth: MediaQuery
                                        .of(context)
                                        .size
                                        .width,
                                    child: ProductsGridTiles(
                                      name: "",
                                      imageUrl:
                                      "https://api.ozzymart.com.au/uploads/productImage/ihempukgo04.png",
                                      id: "",
                                      fromSubProducts: false,
                                      price: "222",
                                    ))),
                      ),
                    ],
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                        height: 80,
                        color: Colors.white,
                        child: Row(
                          children: [
                            Checkbox(
                              value: con.isAll.value,
                              onChanged: (newValue) {
                                con.toggleSelectAll();
                              },
                              shape: const CircleBorder(),
                            ),
                            const Text(
                              "All",
                              style: TextStyle(color: Colors.black),
                            ),
                            const Spacer(),
                            Text(
                              "BDT ${con.totalAmount.value}",
                              style: const TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                  color: Colors.black),
                            ),
                            Padding(
                              padding:
                              const EdgeInsets.symmetric(horizontal: 8),
                              child: GestureDetector(
                                onTap: () {
                                  if(con.selectedIdList.value.isNotEmpty){
                                    Get.to(OrderConfirmation());
                                  }else {
                                    showCustomToast("You Cart is Empty." , isError: true );
                                  }
                                },
                                child: Container(
                                    padding: const EdgeInsets.all(9),
                                    decoration: const BoxDecoration(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(18.0)),
                                      gradient: LinearGradient(
                                          colors: [
                                            Color(0xFFF26D25),
                                            Color(0xFFD64B00),
                                          ],
                                          begin: FractionalOffset(0.0, 0.0),
                                          end: FractionalOffset(1.0, 0.0),
                                          stops: [0.0, 1.0],
                                          tileMode: TileMode.clamp),
                                    ),
                                    child:  Text(
                                      "Checkout (${con.selectedIdList.value.length})",
                                      style: const TextStyle(
                                          fontSize: 14,
                                          color: Colors.white,
                                          fontWeight: FontWeight.normal),
                                    )),
                              ),
                            ),
                          ],
                        )),
                  )
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}

Widget cartAppBar(BuildContext context, CartController con) {
  return AppBar(
    elevation: 0.0,
    automaticallyImplyLeading: false,
    titleSpacing: 0,
    centerTitle: false,
    leading: IconButton(
      onPressed: () {
        Get.back();
      },
      icon: const ImageIcon(
        AssetImage("assets/images/back_btn.png"),
        size: 18.0,
      ),
    ),
    title: Text(
      "Cart(${con.getLengthOfCart()})",
      style: const TextStyle(fontSize: 16, color: Colors.black),
    ),
    actions: <Widget>[
      const SizedBox(
        width: 12,
      ),
      GestureDetector(
          onTap: () {
            Get.find<CartController>().deleteSelectedCartItem();
          },
          child: Image.asset(
            "assets/images/delete.png",
            height: 24,
            width: 24,
          )),
      const SizedBox(
        width: 8,
      ),
      GestureDetector(
        onTap: () {},
        child: Image.asset(
          "assets/images/top_notification.png",
          height: 24,
          width: 24,
        ),
      ),
      SizedBox(
        width: 12,
      ),
    ],
  );
}

Widget emptyCartWidget() {
  return Column(
    children: <Widget>[
      SizedBox(
        height: 70,
        child: Container(
          color: const Color(0xFFFFFFFF),
        ),
      ),
      SizedBox(
        width: double.infinity,
        height: 250,
        child: Image.asset(
          "assets/images/empty_cart.png",
          height: 250,
          width: double.infinity,
        ),
      ),
      SizedBox(
        height: 40,
        child: Container(
          color: Colors.white,
        ),
      ),
      const SizedBox(
        width: double.infinity,
        child: Text(
          "You haven't anything to cart",
          style: TextStyle(
            color: Color(0xFF67778E),
            fontSize: 20,
            fontStyle: FontStyle.normal,
          ),
          textAlign: TextAlign.center,
        ),
      ),
      SizedBox(
        height: 20,
        child: Container(
          color: Colors.white,
        ),
      ),
    ],
  );
}
