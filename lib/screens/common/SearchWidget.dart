import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../searchProductScreen.dart';

class SearchWidget extends StatelessWidget {
  const SearchWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Get.to(const SearchProductList());
      },
      child: Container(
        padding: const EdgeInsets.only(top:  2 , bottom: 2 , right: 2 , left: 8),
        width: MediaQuery.of(context).size.width-100,
        decoration: BoxDecoration(
            border: Border.all(
              color: const Color(0xffF26D25),
              width: 1,
            ),
            color:  Colors.white,
            borderRadius: BorderRadius.circular(32)),
        child: Row(
          children: [
            const Text(
              "What would you like to buy?",
              style: TextStyle(color: Color(0xff7B7B7B) , fontSize: 12),
            ),
            const Spacer(),
            Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  gradient: const LinearGradient(
                      colors: [
                        Color(0xFFF26D25),
                        Color(0xFFD64B00),
                      ],
                      begin: FractionalOffset(0.0, 0.0),
                      end: FractionalOffset(1.0, 0.0),
                      stops: [0.0, 1.0],
                      tileMode: TileMode.clamp),
                  color: const Color(0xffFFEDE4),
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
    );
  }
}
