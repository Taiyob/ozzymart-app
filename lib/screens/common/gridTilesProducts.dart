import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecomerce_ozzymart/screens/products/ProductsDetails.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductsGridTiles extends StatelessWidget {
  String name;
  String imageUrl;
  String id;
  String price;
  bool fromSubProducts = false;

  ProductsGridTiles(
      {Key? key,
      required this.name,
      required this.imageUrl,
      required this.id,
      required this.price,
      required this.fromSubProducts})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.to(() => ProductDetails(productID: id));
      },
      child: Container(
        padding: const EdgeInsets.only(top: 5),
        child: Card(
          color: Colors.white,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(8.0),
            ),
          ),
          elevation: 0,
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                ClipRRect(
                  borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(8)),
                  child: CachedNetworkImage(
                    imageUrl: imageUrl,
                    width: double.infinity,
                  ),
                ),
                Container(
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.only(left: 6, right: 6, top: 5),
                  child: Text((name.length <= 40 ? name : "${name}.."),
                      textAlign: TextAlign.left,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          color: Color(0xFF444444),
                          fontSize: 13,
                          fontWeight: FontWeight.w400)),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
                  child: Row(
                    children: [
                      Image.asset(
                        "assets/images/top_seller.png",
                        height: 13,
                        width: 13,
                      ),
                      const SizedBox(
                        width: 3,
                      ),
                      const Text(
                        "Top Selling in Ozzy Mart",
                        style:
                            TextStyle(fontSize: 11, color: Colors.blueAccent),
                      )
                    ],
                  ),
                ),
                Container(
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.only(left: 6, right: 6, top: 0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text("BDT",
                            style: TextStyle(
                                color: (price != null)
                                    ? const Color(0xFFf67426)
                                    : const Color(0xFF0dc2cd),
                                fontSize: 11,
                                fontWeight: FontWeight.bold)),
                        const SizedBox(
                          width: 4,
                        ),
                        Text((price != null) ? price : 'N/A',
                            style: const TextStyle(
                                color: Color(0xFFf67426),
                                fontSize: 16,
                                fontWeight: FontWeight.w600)),
                        const SizedBox(
                          width: 6,
                        ),
                        const Text("800",
                            style: TextStyle(
                                color: Color(0xFF7B7B7B),
                                fontSize: 13,
                                decoration: TextDecoration.lineThrough
                                )),
                      ],
                    )),
                Padding(
                  padding: const EdgeInsets.only(left: 6, right: 6, top: 0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children:  [
                      const Text(
                        "256 Sold",

                        style: TextStyle(color: Color(0xFFB2B2B2), fontSize: 12),
                      ) ,
                      const SizedBox(width:  4 ,) ,
                      Image.asset("assets/images/star_full.png" , height:  13 , width: 13 ,) ,
                      const Text(
                        "5.5",
                        style: TextStyle(color: Color(0xFFB2B2B2), fontSize: 12),
                      ) ,
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 6, right: 6, top: 0),
                  child: Text(
                    "Free Delivery",

                    style: TextStyle(color: Color(0xFF707070), fontSize: 11),
                  ),
                ) ,
                const SizedBox(
                  height: 8,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
