import 'package:ecomerce_ozzymart/screens/ProductScreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GridTilesCategory extends StatelessWidget {
  String name;
  String imageUrl;
  String slug;
  bool fromSubProducts = false;

  GridTilesCategory(
      {Key? key,
      required this.name,
      required this.imageUrl,
      required this.slug,
      required this.fromSubProducts})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (fromSubProducts) {
          print(slug);
        } else {
          Get.to(() => ProductScreen(fromCategory: false ,));
        }
      },
      child: Card(
          color: Colors.white,
          elevation: 0,
          child: Center(
            child: Column(
              children: <Widget>[
                Image.asset(
                  "assets/images/wireless headset.png",
                  width: 100,
                  height: 100,
                ),
                Text(name,
                    style: const TextStyle(
                        color: Color(0xFF000000),
                        fontFamily: 'Roboto-Light.ttf',
                        fontSize: 12))
              ],
            ),
          )),
    );
  }
}
