import 'package:ecomerce_ozzymart/screens/home/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../generated/assets.dart';

class PaymentStatus extends StatelessWidget {
  const PaymentStatus({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF2F2F2),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: SizedBox(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  StatusOk(context),
                  const SizedBox(
                    height: 40,
                  ),
                  // StatusOk(context)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Widget StatusOk(BuildContext context) {
  return Column(
    children: [
      Row(
        children: [
          SvgPicture.asset(Assets.iconsStatusOk,
              width: 70,
              height: 70,
              color: const Color(0xff10B981),
              semanticsLabel: 'arrow'),
          // here is const Flexible, where I cut const.........
           Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Payment Success",
                  style: TextStyle(
                    fontWeight: FontWeight.normal,
                    fontSize: 24,
                    color: Colors.black,
                  ),
                ),
                SizedBox(
                  height: 8,
                ),
                Text(
                  "Thanks for you payment. we will contact you soon.",
                  style: TextStyle(
                    fontWeight: FontWeight.normal,
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
      const SizedBox(
        height: 20,
      ),
      Container(
          height: 41.0,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4.0),
            gradient: const LinearGradient(
                colors: [Color(0xffff8a4a), Color(0xffD64B00)]),
          ),
          margin: const EdgeInsets.symmetric(
            horizontal: 16.0,
          ),
          child: TextButton(
            onPressed: () {
              Get.off(HomePage());
            },
            style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4.0))),
            child: Container(
              constraints:
                  const BoxConstraints(maxWidth: 300.0, minHeight: 40.0),
              alignment: Alignment.center,
              child: const Text(
                "Go To Home",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white),
              ),
            ),
          )),
    ],
  );
}

Widget StatusFaild(BuildContext context) {
  return Column(
    children: [
      Row(
        children: [
          SvgPicture.asset(Assets.iconsStatusFailed,
              width: 70,
              height: 70,
              color: const Color(0xffEF4444),
              semanticsLabel: 'arrow'),
          // here is const Flexible, where I cut const.
           Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Payment Failed",
                  style: TextStyle(
                    fontWeight: FontWeight.normal,
                    fontSize: 24,
                    color: Colors.black,
                  ),
                ),
                SizedBox(
                  height: 8,
                ),
                Text(
                  "Not enough balance. Error Cod:CC1234_6754",
                  style: TextStyle(
                    fontWeight: FontWeight.normal,
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
      const SizedBox(
        height: 20,
      ),
      Container(
          height: 41.0,
          margin: const EdgeInsets.symmetric(
            horizontal: 16.0,
          ),
          child: TextButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4.0)),
                primary: Colors.white),
            child: Container(
              constraints:
                  const BoxConstraints(maxWidth: 300.0, minHeight: 40.0),
              alignment: Alignment.center,
              child: const Text(
                "Use another payment method",
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xff000000)),
              ),
            ),
          )),
      const SizedBox(
        height: 8,
      ),
      Container(
          height: 41.0,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4.0),
            gradient: const LinearGradient(
                colors: [Color(0xffff8a4a), Color(0xffD64B00)]),
          ),
          margin: const EdgeInsets.symmetric(
            horizontal: 16.0,
          ),
          child: TextButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4.0))),
            child: Container(
              constraints:
                  const BoxConstraints(maxWidth: 300.0, minHeight: 40.0),
              alignment: Alignment.center,
              child: const Text(
                "Try Again",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white),
              ),
            ),
          )),
      const SizedBox(
        height: 8,
      ),
      Container(
          height: 41.0,
          margin: const EdgeInsets.symmetric(
            horizontal: 16.0,
          ),
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                    side: const BorderSide(width: 1, color: Color(0xffF26D25)),
                    borderRadius: BorderRadius.circular(4.0)),
                primary: Colors.white),
            child: Container(
              constraints:
                  const BoxConstraints(maxWidth: 300.0, minHeight: 40.0),
              alignment: Alignment.center,
              child: const Text(
                "Go To Home",
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xffF26D25)),
              ),
            ),
          )),
    ],
  );
}
