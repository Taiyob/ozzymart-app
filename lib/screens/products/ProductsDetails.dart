import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecomerce_ozzymart/controllers/auth_controller.dart';
import 'package:ecomerce_ozzymart/controllers/product_details_controllers.dart';
import 'package:ecomerce_ozzymart/screens/auth/login/login.dart';
import 'package:ecomerce_ozzymart/screens/home/home_page.dart';
import 'package:ecomerce_ozzymart/screens/home/tabs/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../common/CircularProgress.dart';
import '../common/gridTilesProducts.dart';

class ProductDetails extends StatelessWidget {

  final String productID;

  ProductDetails({Key? key, required this.productID}) : super(key: key);

  var controller = Get.find<ProductDetailsController>();

  @override
  Widget build(BuildContext context) {
//    String productID = "92d6ff12-e33c-49d8-5ac6-08da8b22969f" ;
    //print(productID);
    controller.getProductDetails(productID);

    return GetBuilder<AuthController>(builder: (auth) {
      auth.checkIfUserLogin();
      return Scaffold(
          appBar: AppBar(
              title: const Text(
                "",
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
                    Icons.shopping_cart,
                    color: Colors.deepOrange,
                  ),
                  onPressed: () {
                    // do something
                    Get.to(const HomePage(goToPage: 3,));
                  },
                ),
                IconButton(
                  icon: const Icon(
                    Icons.share,
                    color: Colors.deepOrange,
                  ),
                  onPressed: () {
                    // do something
                  },
                ),

              ]),
          body: Obx(() {
            return Padding(
                padding: const EdgeInsets.all(0.0),
                child: Container(
                  color: Colors.white,
                  child: controller.isLoading.value
                      ? Center(
                    child: CircularProgress(),
                  )
                      : Stack(
                    children: [
                      SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 70),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: MediaQuery
                                    .of(context)
                                    .size
                                    .width,
                                height: MediaQuery
                                    .of(context)
                                    .size
                                    .height /
                                    2.5,
                                child: Stack(
                                  children: [
                                    ClipRRect(
                                      borderRadius:
                                      BorderRadius.circular(17),
                                      child: CachedNetworkImage(
                                        width: MediaQuery
                                            .of(context)
                                            .size
                                            .width,
                                        imageUrl: controller
                                            .productResp
                                            .value
                                            ?.data
                                            ?.images
                                            ?.isNotEmpty ==
                                            true
                                            ? controller.productResp.value
                                            ?.data?.images?.first ??
                                            ""
                                            : "",
                                        fit: BoxFit.cover,
                                        placeholder: (context, url) =>
                                        const Center(
                                          child:
                                          CircularProgressIndicator(),
                                        ),
                                        errorWidget:
                                            (context, url, error) =>
                                        const Icon(Icons.error),
                                        height: MediaQuery
                                            .of(context)
                                            .size
                                            .height /
                                            2.5,
                                      ),
                                    ),
                                    Align(
                                      alignment: Alignment.bottomRight,
                                      child: Container(
                                        margin: const EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 12),
                                        width: 60,
                                        height: 30,
                                        child: Card(
                                          color: Colors.white,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(16.0),
                                          ),
                                          child: Padding(
                                            padding:
                                            const EdgeInsets.fromLTRB(
                                                8, 1, 8, 0),
                                            child: Center(
                                              child: Row(
                                                verticalDirection:
                                                VerticalDirection.down,
                                                crossAxisAlignment:
                                                CrossAxisAlignment
                                                    .center,
                                                mainAxisAlignment:
                                                MainAxisAlignment
                                                    .spaceBetween,
                                                mainAxisSize:
                                                MainAxisSize.max,
                                                children: [
                                                  SvgPicture.asset(
                                                    'assets/icons/HeartIcon_2.svg',
                                                    semanticsLabel: 'heart',
                                                    width: 10,
                                                    height: 10,
                                                    color: Colors.black,
                                                  ),
                                                  const Text(
                                                    "12",
                                                    style: TextStyle(
                                                        fontSize: 12),
                                                  )
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.baseline,
                                  textBaseline: TextBaseline.ideographic,
                                  children: [
                                    Text(
                                      "BDT ${controller.productResp.value?.data
                                          ?.price ?? ""}",
                                      style: const TextStyle(
                                          fontSize: 24,
                                          color: Colors.black),
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      "BDT ${controller.productResp.value?.data
                                          ?.price ?? ""}",
                                      style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.grey,
                                          decoration: TextDecoration
                                              .lineThrough),
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    const Center(
                                      child: Text(
                                        "-50%",
                                        style: TextStyle(
                                            fontSize: 13,
                                            color: Colors.grey),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 6,
                              ),
                              const Padding(
                                padding:
                                EdgeInsets.symmetric(horizontal: 8.0),
                                child: Text(
                                    "Price shown before tax, Delivery Fee BDT 100",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                    )),
                              ),
                              const SizedBox(
                                height: 8,
                              ),
                              const Padding(
                                padding:
                                EdgeInsets.symmetric(horizontal: 8),
                                child: Text(
                                    "Lorem ipsum dolor sit amet, consectetur adipiscing elit.",
                                    maxLines: 2,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.black,
                                    )),
                              ),
                              // Container(
                              //   width: double.infinity,
                              //   padding: const EdgeInsets.symmetric(
                              //       vertical: 10, horizontal: 10),
                              //   color: const Color(0xFFFFFFFF),
                              //   child: Text(
                              //     controller.productResp.value?.data
                              //             ?.productName ??
                              //         "",
                              //     style: const TextStyle(
                              //       fontSize: 16,
                              //       color: Colors.black,
                              //     ),
                              //   ),
                              // ),
                              const SizedBox(
                                height: 5,
                              ),

                              Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 2, horizontal: 10),
                                color: Colors.white,
                                child: Row(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.center,
                                  mainAxisAlignment:
                                  MainAxisAlignment.start,
                                  children: [
                                    RatingBar.builder(
                                      itemSize: 12,
                                      initialRating: 5,
                                      minRating: 1,
                                      direction: Axis.horizontal,
                                      allowHalfRating: true,
                                      itemCount: 5,
                                      itemPadding:
                                      const EdgeInsets.symmetric(
                                          horizontal: 0.0),
                                      itemBuilder: (context, _) =>
                                      const Icon(
                                        Icons.star,
                                        color: Colors.orange,
                                      ),
                                      onRatingUpdate: (rating) {
                                        print(rating);
                                      },
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    const Text("5.0",
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.black,
                                        )),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    const Text("5 orders",
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.black,
                                        )),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 8,
                              ),
                              Container(
                                color: const Color(0xFFF2F2F2),
                                height: 10,
                              ),
                              colorSelectionWidget(context),
                              Container(
                                color: const Color(0xFFF2F2F2),
                                height: 10,
                              ),
                              deliveryInfoWidget(context),
                              Container(
                                color: const Color(0xFFF2F2F2),
                                height: 10,
                              ),
                              reviewInfoWidget(context),
                              const SizedBox(
                                height: 5,
                              ),
                              Container(
                                color: const Color(0xFFF2F2F2),
                                height: 10,
                              ),
                              itemDescription(),

                              Container(
                                width: MediaQuery
                                    .of(context)
                                    .size
                                    .width,
                                color: const Color(0xFFF2F2F2),
                                child: const Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 16.0, vertical: 8.0),
                                  child: Text(
                                    "More To Love",
                                    style: TextStyle(
                                        color: Color(0xff1E1E1E),
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                              Container(
                                color: const Color(0xFFF2F2F2),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16.0, vertical: 0.0),
                                  child: MasonryGridView.builder(
                                      physics:
                                      const NeverScrollableScrollPhysics(),
                                      gridDelegate:
                                      const SliverSimpleGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 2),
                                      itemCount: 22,
                                      shrinkWrap: true,
                                      itemBuilder: (context, index) =>
                                          LimitedBox(
                                              maxWidth:
                                              MediaQuery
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
                              ),
                            ],
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          color: Colors.white,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 10),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                // const Icon(
                                //   Icons.favorite_border,
                                //   color: Color(0xFF5e5e5e),
                                // ),
                                const Spacer(),
                                Container(
                                  decoration: const BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                        bottomLeft: Radius.circular(16),
                                        topLeft: Radius.circular(16)),
                                    gradient: LinearGradient(
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,

                                      colors: [
                                        Color(0xFFF59E0B),
                                        Color(0xFFD64B00)
                                      ],

                                    ),
                                    color: Color(0xFFF59E0B),
                                  ),
                                  width: MediaQuery
                                      .of(context)
                                      .size
                                      .width / 3,
                                  height: 40,
                                  child: ElevatedButton(
                                    style: ButtonStyle(
                                        elevation: MaterialStateProperty.all(0),
                                        backgroundColor:
                                        MaterialStateProperty.all(
                                            Colors.transparent),
                                        shadowColor:
                                        MaterialStateProperty.all(
                                            Colors.transparent),
                                        shape: MaterialStateProperty.all<
                                            RoundedRectangleBorder>(
                                          const RoundedRectangleBorder(
                                            borderRadius: BorderRadius.only(
                                                bottomLeft:
                                                Radius.circular(16),
                                                topLeft:
                                                Radius.circular(16)),
                                          ),
                                        )),
                                    onPressed: () {
                                      if( auth.isUserLoggedIn){
                                        controller.insertCartItem(goToCart: true);
                                      }else {
                                        Get.to(LoginScreen());
                                      }

                                    },
                                    child: const Text('Buy Now'),
                                  ),
                                ),
                                Container(
                                  decoration: const BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                        bottomRight: Radius.circular(16),
                                        topRight: Radius.circular(16)),
                                    gradient: LinearGradient(
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,

                                      colors: [
                                        Color(0xFF1F72D1),
                                        Color(0xFF00336D)
                                      ],

                                    ),
                                    color: Color(0xFFF59E0B),
                                  ),
                                  width: MediaQuery
                                      .of(context)
                                      .size
                                      .width / 3,
                                  height: 40,
                                  child: ElevatedButton(
                                    style: ButtonStyle(
                                        shadowColor:
                                        MaterialStateProperty.all(
                                            Colors.transparent),
                                        elevation: MaterialStateProperty.all(0),
                                        backgroundColor:
                                        MaterialStateProperty.all<
                                            Color>(Colors.transparent),
                                        shape: MaterialStateProperty.all<
                                            RoundedRectangleBorder>(
                                          const RoundedRectangleBorder(
                                            borderRadius: BorderRadius.only(
                                                bottomRight:
                                                Radius.circular(16),
                                                topRight:
                                                Radius.circular(16)),
                                          ),
                                        )),
                                    onPressed: () {
                                     if( auth.isUserLoggedIn){
                                       controller.insertCartItem();
                                     }else {
                                       Get.to(LoginScreen());
                                     }

                                    },
                                    child: const Text('Add To Cart'),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ));
          }));
    });
  }

  Widget itemDescription() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Item Description",
            style: TextStyle(fontSize: 14, color: Color(0xFF1E1E1E)),
          ),
          const Text(
            "Donec sit amet vehicula nibh. Vestibulum finibus felis tellus,sit amet malesuada nibh ornare eget. Morbi dapibus vitaenisl vitae molestie. Praesent non consequat nulla",
            style: TextStyle(fontSize: 12, color: Color(0xFF1E1E1E)),
          ),
        ],
      ),
    );
  }

  Widget colorSelectionWidget(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                "Color",
                style: TextStyle(fontSize: 14, color: Color(0xFF1E1E1E)),
              ),
              const Spacer(),
              Image.asset(
                "assets/images/chevron_ight.png",
                height: 22,
                width: 22,
              )
            ],
          ),
          SizedBox(
              width: MediaQuery
                  .of(context)
                  .size
                  .width,
              height: 70.0,
              child: ListView(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 4, 4, 0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(6.0),
                      ),
                      width: 60.0,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 4, 4, 0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(6.0),
                      ),
                      width: 60.0,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 4, 4, 0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(6.0),
                      ),
                      width: 60.0,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 4, 4, 0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(6.0),
                      ),
                      width: 60.0,
                    ),
                  ),
                ],
              )),
          const SizedBox(
            height: 5,
          ),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                "Specification",
                style: TextStyle(fontSize: 14, color: Color(0xFF1E1E1E)),
              ),
              const Spacer(),
              Image.asset(
                "assets/images/chevron_ight.png",
                height: 22,
                width: 22,
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget reviewInfoWidget(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                "Reviews (8)",
                style: TextStyle(fontSize: 14, color: Color(0xFF1E1E1E)),
              ),
              const Spacer(),
              RatingBar.builder(
                itemSize: 12,
                initialRating: 3.5,
                minRating: 1,
                direction: Axis.horizontal,
                allowHalfRating: true,
                itemCount: 5,
                itemPadding: const EdgeInsets.symmetric(horizontal: 0.0),
                itemBuilder: (context, _) =>
                const Icon(
                  Icons.star,
                  color: Color(0xff3E3E3E),
                ),
                onRatingUpdate: (rating) {
                  print(rating);
                },
              ),
              const Text(
                "  3.5 ",
                style: TextStyle(fontSize: 12, color: Color(0xFF1E1E1E)),
              ),
              Image.asset(
                "assets/images/chevron_ight.png",
                height: 22,
                width: 22,
              )
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              reviewItem(context),
              reviewItem(context),
              reviewItem(context),
              reviewItem(context),
              reviewItem(context),
              reviewItem(context),
              const Padding(
                padding: EdgeInsets.only(left: 0.0),
                child: Text(
                  "View All",
                  style: TextStyle(fontSize: 12, color: Colors.blue),
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget deliveryInfoWidget(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                "Discount & Coupons",
                style: TextStyle(fontSize: 14, color: Color(0xFF1E1E1E)),
              ),
              const Spacer(),
              Image.asset(
                "assets/images/chevron_ight.png",
                height: 22,
                width: 22,
              )
            ],
          ),
          SizedBox(
              width: MediaQuery
                  .of(context)
                  .size
                  .width,
              height: 60.0,
              child: ListView(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 4, 4, 0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xffE8E8E8),
                        borderRadius: BorderRadius.circular(6.0),
                      ),
                      width: 160.0,
                      // here is const Column, where I cut const.
                      child:  Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "BDT 100 Off",
                            style: TextStyle(
                                color: Colors.deepOrangeAccent, fontSize: 14),
                          ),
                          Text(
                            "Valentine coupon",
                            style: TextStyle(
                                color: Colors.deepOrangeAccent, fontSize: 14),
                          )
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 4, 4, 0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xffE8E8E8),
                        borderRadius: BorderRadius.circular(6.0),
                      ),
                      width: 160.0,
                      // here is const Column, where I cut const.
                      child:  Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "BDT 100 Off",
                            style: TextStyle(
                                color: Colors.deepOrangeAccent, fontSize: 14),
                          ),
                          Text(
                            "Valentine coupon",
                            style: TextStyle(
                                color: Colors.deepOrangeAccent, fontSize: 14),
                          )
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 4, 4, 0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xffE8E8E8),
                        borderRadius: BorderRadius.circular(6.0),
                      ),
                      width: 160.0,
                      // here is const Column, where I cut const.
                      child:  Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "BDT 100 Off",
                            style: TextStyle(
                                color: Colors.deepOrangeAccent, fontSize: 14),
                          ),
                          Text(
                            "Valentine coupon",
                            style: TextStyle(
                                color: Colors.deepOrangeAccent, fontSize: 14),
                          )
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 4, 4, 0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xffE8E8E8),
                        borderRadius: BorderRadius.circular(6.0),
                      ),
                      width: 160.0,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: const [
                          Text(
                            "BDT 100 Off",
                            style: TextStyle(
                                color: Colors.deepOrangeAccent, fontSize: 14),
                          ),
                          Text(
                            "Valentine coupon",
                            style: TextStyle(
                                color: Colors.deepOrangeAccent, fontSize: 14),
                          )
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 4, 4, 0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xffE8E8E8),
                        borderRadius: BorderRadius.circular(6.0),
                      ),
                      width: 160.0,
                      // here is const Column, where I cut const.........
                      child:  Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "BDT 100 Off",
                            style: TextStyle(
                                color: Colors.deepOrangeAccent, fontSize: 14),
                          ),
                          Text(
                            "Valentine coupon",
                            style: TextStyle(
                                color: Colors.deepOrangeAccent, fontSize: 14),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              )),
          const SizedBox(
            height: 15,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                "Delivery",
                style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF1E1E1E),
                    fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              Image.asset(
                "assets/images/location.png",
                height: 14,
                width: 14,
              ),
              const Text(
                "  To Gulshan",
                style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF7B7B7B),
                    fontWeight: FontWeight.bold),
              ),
              Image.asset(
                "assets/images/chevron_ight.png",
                height: 22,
                width: 22,
              )
            ],
          ),
          const SizedBox(
            height: 12,
          ),
          const Text(
            "Shipping: BDT 50",
            style: TextStyle(
                fontSize: 14,
                color: Color(0xFF1E1E1E),
                fontWeight: FontWeight.bold),
          ),
          const Text(
            "From Mirpur Via e-courier",
            style: TextStyle(
                fontSize: 14,
                color: Color(0xFF7B7B7B),
                fontWeight: FontWeight.normal),
          ),
          const Text(
            "Estimated delivery: 8-24 Hr",
            style: TextStyle(
                fontSize: 14,
                color: Color(0xFF7B7B7B),
                fontWeight: FontWeight.normal),
          ),
          const SizedBox(
            height: 16,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                "Service",
                style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF1E1E1E),
                    fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              const Text(
                "7 days Buyer protection",
                style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF7B7B7B),
                    fontWeight: FontWeight.bold),
              ),
              Image.asset(
                "assets/images/chevron_ight.png",
                height: 22,
                width: 22,
              )
            ],
          ),
          const SizedBox(
            height: 10,
          )
        ],
      ),
    );
  }

  Widget reviewItem(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: const [
              Icon(
                Icons.person,
                color: Colors.black,
              ),
              Text(
                "b*********y",
                style: TextStyle(fontSize: 12, color: Color(0xFF3E3E3E)),
              ),
              Spacer(),
              Text(
                "12 Aug 2022",
                style: TextStyle(fontSize: 12, color: Color(0xFFB2B2B2)),
              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: RatingBar.builder(
              itemSize: 12,
              initialRating: 3.5,
              minRating: 1,
              direction: Axis.horizontal,
              allowHalfRating: true,
              itemCount: 5,
              itemPadding: const EdgeInsets.symmetric(horizontal: 0.0),
              itemBuilder: (context, _) =>
              const Icon(
                Icons.star,
                color: Color(0xff3E3E3E),
              ),
              onRatingUpdate: (rating) {
                print(rating);
              },
            ),
          ),
          const Text(
            "lorem ipsum description, delivery fast, the seller recommend! description, delivery fast, the seller recommend! ",
            textAlign: TextAlign.start,
            style: TextStyle(fontSize: 12, color: Color(0xff3e3e3e)),
          )
        ],
      ),
    );
  }
}
