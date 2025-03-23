import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecomerce_ozzymart/screens/products/ProductsDetails.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../common/DrawerWidget.dart';
import '../../common/PopularMenu.dart';
import '../../common/SearchWidget.dart';
import '../../common/TopPromoSlider.dart';
import '../../common/gridTilesProducts.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        drawer: const DrawerWidget(),
        appBar: AppBar(
          automaticallyImplyLeading: true,
          centerTitle: true,
          title: const SearchWidget(),
        ),
        body: SingleChildScrollView(
          child: Container(
            color: const Color(0xFFf5f6f7),
            child: Column(
              children: <Widget>[

                firstOrderCoupon(context),
                TopPromoSlider(),
                PopularMenu(),
                bestFeature(context),
                SizedBox(
                    height: 5,
                    child: Container(
                      color: const Color(0xFFf5f6f7),
                    )),
                superDealContainer(context),
                // bottomProductContainer(),
                SizedBox(
                  height: 10,
                  child: Container(
                    color: const Color(0xFFf5f6f7),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget firstOrderCoupon(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        padding: const EdgeInsets.all(8),
        width: MediaQuery
            .of(context)
            .size
            .width,
        decoration: BoxDecoration(
            color: const Color(0xffFFEDE4),
            borderRadius: BorderRadius.circular(8)),
        child: Column(
          children: [
            Text(
              "A specconst ial treat for new member! ",
              style: TextStyle(fontSize: 14, color: Color(0xffD64B00)),
            ),
            Card(
              color: const Color(0xffF26D25),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    vertical: 5, horizontal: 12),
                child: Row(
                  children: [
                    const Text(
                      "BDT 100 off first orders  BDT 1000+ ",
                      style: TextStyle(fontSize: 12, color: Colors.white),
                    ),
                    const Spacer(),
                    Container(
                      alignment: Alignment.center,
                      width: 80,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16)),
                      child: const Center(
                        child: Text(
                          "Claim",
                          style:
                          TextStyle(color: Color(0xffD64B00), fontSize: 15),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget bestFeature(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Container(
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(6)),
        padding: const EdgeInsets.all(10),
        height: 75,
        alignment: Alignment.center,
        width: MediaQuery
            .of(context)
            .size
            .width,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Stack(
              children: [
                Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: const Color(0xffF7F7F7),
                      borderRadius: BorderRadius.circular(8)),
                  padding: const EdgeInsets.all(8),
                  child: const Text(
                    "Safe & reliable \npayments",
                    style: TextStyle(fontSize: 12, color: Color(0xFF1E1E1E)),
                  ),
                ),
                Positioned.fill(
                  child: Align(
                    alignment: Alignment.bottomRight,
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: SvgPicture.asset('assets/icons/sequre_payment.svg',
                          width: 20, height: 20, semanticsLabel: 'arrow'),
                    ),
                  ),
                ),
              ],
            ),
            Stack(
              children: [
                Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: const Color(0xffF7F7F7),
                      borderRadius: BorderRadius.circular(8)),
                  padding:
                  const EdgeInsets.symmetric(vertical: 8, horizontal: 18),
                  child: const Text(
                    "Money back\nguarantee",
                    style: TextStyle(fontSize: 12, color: Color(0xFF1E1E1E)),
                  ),
                ),
                Positioned.fill(
                  child: Align(
                    alignment: Alignment.bottomRight,
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: SvgPicture.asset('assets/icons/money_back.svg',
                          width: 20, height: 20, semanticsLabel: 'arrow'),
                    ),
                  ),
                ),
              ],
            ),
            Stack(
              children: [
                Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: const Color(0xffF7F7F7),
                      borderRadius: BorderRadius.circular(8)),
                  padding: const EdgeInsets.all(8),
                  child: const Text(
                    "24/7 Customer\nservice",
                    style: TextStyle(fontSize: 12, color: Color(0xFF1E1E1E)),
                  ),
                ),
                Positioned.fill(
                  child: Align(
                    alignment: Alignment.bottomRight,
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: SvgPicture.asset('assets/icons/customer_care.svg',
                          width: 20, height: 20, semanticsLabel: 'arrow'),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget superDealContainer(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        padding: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(6)),
        width: MediaQuery
            .of(context)
            .size
            .width,
        child: Column(
          children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: const TextSpan(
                        text: 'Super',
                        style: TextStyle(
                            color: Color(0xff00428D),
                            fontSize: 16,
                            fontWeight: FontWeight.w500),
                        children: <TextSpan>[
                          TextSpan(
                              text: 'Deals',
                              style: TextStyle(
                                  color: Color(0xffF26D25),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ),
                    const Text(
                      "Top product. Incredible price.",
                      style: TextStyle(fontSize: 12, color: Color(0xff7B7B7B)),
                    )
                  ],
                ),
                const Spacer(),
                timerContainer()
              ],
            ),
            Row(
              children: [superDealItem(), superDealItem()],
            )
          ],
        ),
      ),
    );
  }

  Widget superDealItem() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [

              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: CachedNetworkImage(
                  imageUrl:
                  "https://brand.assets.adidas.com/image/upload/f_auto,fl_lossy,q_1/enUS/Images/SEO_Forum-Size-Guide_Mastead_Teaser-Carousel_tcm221-919208.jpg",
                  width: 100,
                  height: 110,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned.fill(
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(6),
                          bottomRight: Radius.circular(6)),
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
                    child: const Text(
                      "-20%",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const Text(
            "BDT 1,000.00",
            style: TextStyle(
                fontSize: 15,
                color: Color(0xff1e1e1e),
                fontWeight: FontWeight.w500),
          ),
          const Text(
            "12200 orders",
            style: TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget timerContainer() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(3),
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: Colors.black, borderRadius: BorderRadius.circular(6)),
          child: Text(
            "12",
            style: TextStyle(color: Colors.white, fontSize: 12),
          ),
        ),
        const SizedBox(
          width: 2,
        ),
        Text(
          ":",
          style: TextStyle(color: Colors.black, fontSize: 18),
        ),
        const SizedBox(
          width: 2,
        ),
        Container(
          padding: const EdgeInsets.all(3),
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: Colors.black, borderRadius: BorderRadius.circular(6)),
          child: Text(
            "08",
            style: TextStyle(color: Colors.white, fontSize: 12),
          ),
        ),
        const SizedBox(
          width: 2,
        ),
        Text(
          ":",
          style: TextStyle(color: Colors.black, fontSize: 18),
        ),
        const SizedBox(
          width: 2,
        ),
        Container(
          padding: const EdgeInsets.all(3),
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: Colors.black, borderRadius: BorderRadius.circular(6)),
          child: Text(
            "12",
            style: TextStyle(color: Colors.white, fontSize: 12),
          ),
        ),
        const SizedBox(
          width: 2,
        ),
        Image.asset(
          "assets/images/chevron_ight.png",
          width: 18,
          height: 18,
        )
      ],
    );
  }

  Widget bottomProductContainer() {
    return Container(
      color: const Color(0xFFf5f6f7),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 20),
            child: Row(
              children: [
                SvgPicture.asset('assets/icons/down_arrow.svg',
                    width: 14,
                    height: 14,
                    color: const Color(0xffF26D25),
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
                    width: 14,
                    height: 14,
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
                SvgPicture.asset('assets/icons/up_arrow.svg',
                    width: 14,
                    height: 14,
                    color: const Color(0xff3E3E3E),
                    semanticsLabel: 'arrow'),
                SvgPicture.asset('assets/icons/down_arrow.svg',
                    width: 14, height: 14, semanticsLabel: 'arrow'),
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
                SvgPicture.asset('assets/icons/filter.svg',
                    width: 14,
                    height: 14,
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
          ),
          Padding(
            padding:
            const EdgeInsets.symmetric(horizontal: 16.0, vertical: 0.0),
            child: MasonryGridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate:
                const SliverSimpleGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2),
                itemCount: 14,
                shrinkWrap: true,
                itemBuilder: (context, index) =>
                    SizedBox(
                        width: MediaQuery
                            .of(context)
                            .size
                            .width,
                        child: InkWell(
                          onTap: () {
                            Get.to(ProductDetails(
                              productID: "92d6ff12-e33c-49d8-5ac6-08da8b22969f",));
                          },
                          child: ProductsGridTiles(
                            name: "",
                            imageUrl:
                            "https://api.ozzymart.com.au/uploads/productImage/ihempukgo04.png",
                            id: "",
                            fromSubProducts: false,
                            price: "222",
                          ),
                        ))),
          )
        ],
      ),
    );
  }
}
