import 'package:ecomerce_ozzymart/controllers/product_controllers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';

import 'common/CircularProgress.dart';
import 'common/gridTilesProducts.dart';

class ProductScreen extends StatelessWidget {

  final  bool fromCategory;
  final  String categoryName;
  ProductScreen({Key? key, required  this.fromCategory , this.categoryName = "" }) : super(key: key);

  var  controller = Get.find<ProductController>();

  @override
  Widget build(BuildContext context) {

    if(
    !fromCategory
    ){
      controller.getAllProducts();
    }else {
      controller.getAllProductsWithCategory(categoryName);
    }

    return Scaffold(
        appBar: AppBar(
          title: const Text(
            "Our Products",
            style: TextStyle(color: Colors.deepOrange),
          ),
        ),
        body: Obx(() {
          return Container(
            height: MediaQuery.of(context).size.height,
            color: const Color(0xFFF2F2F2),
            child: Padding(
              padding: const EdgeInsets.only(left: 8.0 , right:  8.0 , top:  8.0),
              child: controller.isLoading.value
                    ? CircularProgress()
                    : MasonryGridView.builder(
                        gridDelegate:
                            const SliverSimpleGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2),
                        itemCount: controller.mainProductList.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return GridTile(
                              child: ProductsGridTiles(
                            name: controller.mainProductList[index].productName
                                .toString(),
                            imageUrl: controller.mainProductList[index].image
                                .toString(),
                            id: controller.mainProductList[index].id.toString(),
                            price: controller.mainProductList[index].price
                                .toString(),
                            fromSubProducts: false,
                          ));
                        },
                      ),
            ),
          );
        }));
  }
}
