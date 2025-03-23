import 'package:ecomerce_ozzymart/controllers/cart_controller.dart';
import 'package:ecomerce_ozzymart/models/ProductListResp.dart';
import 'package:ecomerce_ozzymart/repo/ProductDetailsResp.dart';
import 'package:ecomerce_ozzymart/repo/product_repo.dart';
import 'package:ecomerce_ozzymart/screens/home/home_page.dart';
import 'package:ecomerce_ozzymart/screens/home/tabs/home_screen.dart';
import 'package:get/get.dart';

import '../database/local_database.dart';
import '../services/local_database.dart';

class ProductDetailsController extends GetxController implements GetxService {
  final ProductRepo productRepo;
  final appDB = LocalDatabase().getDatabase();


  ProductDetailsController({required this.productRepo});


  final Rx<ProductDetailsResp?> productResp = (null as ProductDetailsResp?).obs;
  var isLoading = false.obs;
  var showError = false.obs;
  var errorText = "".obs;



  updateCartItem(String productID , String qty ) async {
    // save the update
      Get.find<CartController>().updateCartToOnline(productID, qty);

  }


  insertCartItem({goToCart = false}) async {
    // save the update
    var item = productResp.value?.data;

    if(item != null ){



      Get.find<CartController>().addCartToOnline(item.productCombinationId.toString() , goToCart: goToCart) ;



      // var product = CartItemData(productId: item.productCombinationId.toString() ,
      //     name: item.productName.toString(), image:  item.images?.first.toString() ?? "", qty: 1, price: item.price!.toDouble() ?? 0.0 ) ;
      // await appDB.insertCartItem(product) ;

    }
    else {
      print("object is null");
    }

  }


  getProductDetails(String pid) async {
    isLoading.value = true;
    var response = await productRepo.fetchProductDetails(pid);

    if (response?.isSuccess == true) {
      isLoading.value = false;
      showError.value = false;

      var item = response;
      if (item != null) {
        print("------------------------------------------ Data ");

        productResp.value = item;
      }
    }
    else {
      print("------------------------------------------ errror ");

      isLoading.value = false;
      showError.value = true;
      if (response?.errors?.isNotEmpty == true) {
        errorText.value = response?.errors?.first.toString() ?? "Error Found";
      } else {
        print("------------------------------------------ errror ");
        errorText.value =
            "Api Error Found with Status Code ${response?.statusCode}";
      }
    }
  }
}
