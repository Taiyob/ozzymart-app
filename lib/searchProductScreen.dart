import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecomerce_ozzymart/controllers/Search_controllers.dart'
    as searchCon;
import 'package:ecomerce_ozzymart/models/ProductListResp.dart';
import 'package:ecomerce_ozzymart/screens/products/ProductsDetails.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class SearchProductList extends StatefulWidget {
  const SearchProductList({Key? key}) : super(key: key);

  @override
  State<SearchProductList> createState() => _SearchProductListState();
}

class _SearchProductListState extends State<SearchProductList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(child: Obx(() {
        return Column(
          children: [
            Row(
              children: [
                IconButton(
                  color: Colors.black,
                  icon: const Icon(Icons.arrow_back),
                  iconSize: 22.0,
                  onPressed: () {
                    Get.back();
                  },
                ),
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    padding: const EdgeInsets.only(
                        top: 2, bottom: 2, right: 2, left: 8),
                    width: MediaQuery.of(context).size.width - 100,
                    decoration: BoxDecoration(
                        color: const Color(0xffE8E8E8),
                        borderRadius: BorderRadius.circular(32)),
                    child: Row(
                      children: [
                        TextField(
                            controller: Get.find<searchCon.SearchController>()
                                .searchTermController,
                            textInputAction: TextInputAction.search,
                            style: const TextStyle(
                                color: Color(0xff7B7B7B), fontSize: 12),
                            decoration: const InputDecoration(
                              isDense: true,
                              border: InputBorder.none,
                              constraints: BoxConstraints.tightFor(
                                width: 200,
                              ),
                              hintText: "What would you like to buy?",
                              hintStyle: TextStyle(
                                  color: Color(0xff7b7b7b),
                                  fontWeight: FontWeight.w300),
                            ),
                            onSubmitted: (value) {
                              Get.find<searchCon.SearchController>()
                                  .searchProducts();
                            }),
                        const Spacer(),
                        Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(22)),
                          height: 29,
                          width: 60,
                          child: Image.asset(
                            "assets/images/search_icon.png",
                            width: 16,
                            height: 16,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: Row(
                children: [
                  SvgPicture.asset('assets/icons/down_arrow.svg',
                      width: 7,
                      height: 12,
                      color: Color(0xffF26D25),
                      semanticsLabel: 'arrow'),
                  const SizedBox(
                    width: 4,
                  ),
                  const Text(
                    "Best Match",
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                      color: Color(0xffF26D25),
                    ),
                  ),
                  const SizedBox(
                    width: 14,
                  ),
                  SvgPicture.asset('assets/icons/down_arrow.svg',
                      width: 7,
                      height: 12,
                      color: const Color(0xff3E3E3E),
                      semanticsLabel: 'arrow'),
                  const SizedBox(
                    width: 4,
                  ),
                  const Text(
                    "Order",
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                      color: Color(0xff3E3E3E),
                    ),
                  ),
                  const SizedBox(
                    width: 14,
                  ),
                  SvgPicture.asset('assets/icons/up_down_arrow.svg',
                      width: 17, height: 17, semanticsLabel: 'arrow'),
                  const SizedBox(
                    width: 4,
                  ),
                  const Text(
                    "Price",
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                      color: Color(0xffF26D25),
                    ),
                  ),
                  const Spacer(),
                  const SizedBox(
                    width: 14,
                  ),
                  InkWell(
                    onTap: () {
                      showFilter(context);
                    },
                    child: Row(
                      children: [
                        SvgPicture.asset('assets/icons/filter.svg',
                            width: 17,
                            height: 17,
                            color: const Color(0xff3E3E3E),
                            semanticsLabel: 'arrow'),
                        const SizedBox(
                          width: 4,
                        ),
                        const Text(
                          "Filter",
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 12,
                            color: Color(0xff3E3E3E),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height - 130,
              child: (Get.find<searchCon.SearchController>()
                      .mainProductList
                      .isNotEmpty)
                  ? ListView.builder(
                      padding: const EdgeInsets.all(8),
                      itemCount: Get.find<searchCon.SearchController>()
                          .mainProductList
                          .length,
                      itemBuilder: (BuildContext context, int index) {
                        var item = Get.find<searchCon.SearchController>()
                            .mainProductList[index];
                        return searchProductItem(context, item);
                      })
                  : Center(
                      child: Get.find<searchCon.SearchController>()
                              .searchTermController
                              .text
                              .isNotEmpty
                          ? const Text("No Item Found.")
                          : const Text(""),
                    ),
            )
          ],
        );
      })),
    );
  }

  void showFilter(BuildContext context) {
    RangeValues currentRangeValues = RangeValues(
        Get.find<searchCon.SearchController>().minPrice,
        Get.find<searchCon.SearchController>().maxPrice);

    showModalBottomSheet(
        constraints: BoxConstraints.loose(Size(
            MediaQuery.of(context).size.width,
            MediaQuery.of(context).size.height * 0.85)),
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
        context: context,
        builder: (context) {
          return StatefulBuilder(builder:
              (BuildContext context, void Function(void Function()) setState) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: [
                      const Spacer(),
                      const Text(
                        "Filter",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                      const Spacer(),
                      InkWell(
                        onTap: () {
                          Get.back();
                        },
                        child: Image.asset(
                          "assets/images/cross.png",
                          height: 24,
                          width: 24,
                        ),
                      )
                    ],
                  ),
                  const Text(
                    "Price",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                  ),
                  RangeSlider(
                    values: currentRangeValues,
                    max: 50000,
                    divisions: 20,
                    labels: RangeLabels(
                      currentRangeValues.start.round().toString(),
                      currentRangeValues.end.round().toString(),
                    ),
                    onChanged: (RangeValues values) {
                      setState(() {
                        currentRangeValues = values;
                        Get.find<searchCon.SearchController>().minPrice =
                            currentRangeValues.start;
                        Get.find<searchCon.SearchController>().maxPrice =
                            currentRangeValues.end;
                      });
                    },
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      const Spacer(),
                      ElevatedButton(
                        child: const Text("Apply Filter"),
                        onPressed: () {
                          Get.back();

                          Get.find<searchCon.SearchController>()
                              .searchProducts();
                        },
                      ),
                      const Spacer()
                    ],
                  )
                ],
              ),
            );
          });
        });
  }

  Widget searchProductItem(BuildContext context, Items item) {
    return InkWell(
      onTap: (){
        Get.to(() => ProductDetails(productID: item.id.toString()));
      },
      child: Container(
          padding: const EdgeInsets.only(top: 8),
          width: MediaQuery.of(context).size.width,
          child: Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
            margin: const EdgeInsets.all(0),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: CachedNetworkImage(
                      imageUrl: item.image.toString(),
                      placeholder: (context, url) =>  SvgPicture.asset('assets/icons/image.svg',
                          width: 64, height: 64, semanticsLabel: 'arrow' , fit: BoxFit.cover,),
                      height: 70,
                      width: 70,
                      // fit: BoxFit.cover,
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 220,
                        child: Text(
                          item.productName.toString(),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: const TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: Color(0xff1E1E1E),
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          SvgPicture.asset('assets/icons/top_selling_icon.svg',
                              width: 13, height: 13, semanticsLabel: 'arrow'),
                          const SizedBox(
                            width: 4,
                          ),
                          const Text(
                            "Top Selling in Ozzy Mart",
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 11,
                              color: Color(0xff1F72D1),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          const Text(
                            "BDT",
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                              color: Color(0xffF26D25),
                            ),
                          ),
                          const SizedBox(
                            width: 6,
                          ),
                          Text(
                            item.price.toString(),
                            style: const TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 16,
                              color: Color(0xffF26D25),
                            ),
                          ),
                          const SizedBox(
                            width: 4,
                          ),
                          // Text(
                          //   "1231",
                          //   style: TextStyle(
                          //     decoration: TextDecoration.lineThrough,
                          //     fontWeight: FontWeight.w400,
                          //     fontSize: 13,
                          //     color: Color(0xff7B7B7B),
                          //   ),
                          // ),
                        ],
                      ),
                      Row(
                        children: [
                          const Text(
                            "2345",
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                              color: Color(0xffB2B2B2),
                            ),
                          ),
                          const SizedBox(
                            width: 4,
                          ),
                          const Text(
                            "Sold",
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                              color: Color(0xffB2B2B2),
                            ),
                          ),
                          const SizedBox(
                            width: 4,
                          ),
                          SvgPicture.asset('assets/icons/StarIcon.svg',
                              width: 13, height: 13, semanticsLabel: 'arrow'),
                          const SizedBox(
                            width: 4,
                          ),
                          const Text(
                            "5.5",
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                              color: Color(0xffB2B2B2),
                            ),
                          ),
                        ],
                      ),
                      const Text(
                        "Free Delivery",
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                          color: Color(0xff7B7B7B),
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  // Padding(
                  //   padding: const EdgeInsets.all(8.0),
                  //   child: SvgPicture.asset('assets/icons/horijontal_menu.svg',
                  //       width: 12, height: 12, semanticsLabel: 'arrow'),
                  // )
                ],
              ),
            ),
          )),
    );
  }
}
