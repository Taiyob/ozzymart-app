import 'package:ecomerce_ozzymart/database/local_database.dart';
import 'package:ecomerce_ozzymart/models/ProductListResp.dart';
import 'package:ecomerce_ozzymart/repo/product_repo.dart';
import 'package:get/get.dart';

import '../services/local_database.dart';

class ProductController extends GetxController implements GetxService {
  final ProductRepo productRepo;


  ProductController({required this.productRepo});

  var mainProductList = List<Items>.empty(growable: true).obs;
  var productResp = "".obs;

  // final Rx<ProductDetailsResp?> productResp = (null as ProductDetailsResp?).obs;
  var isLoading = false.obs;
  var showError = false.obs;
  var errorText = "".obs;

  getAllProducts() async {
    isLoading.value = true;
    var response = await productRepo.fetchProducts("1");

    if (response.isSuccess == true) {
      isLoading.value = false;
      showError.value = false;

      var items = response.data?.items;
      if (items != null) {
        mainProductList.assignAll(items);
      }
    } else {
      isLoading.value = false;
      showError.value = true;
      if (response.errors?.isNotEmpty == true) {
        errorText.value = response.errors?.first.toString() ?? "Error Found";
      } else {
        errorText.value =
            "Api Error Found with Status Code ${response.statusCode}";
      }
    }
  }


  getAllProductsWithCategory(String category ) async {
    isLoading.value = true;
    var response = await productRepo.fetchProductsWithCateGory("1" , category );

    if (response.isSuccess == true) {
      isLoading.value = false;
      showError.value = false;

      var items = response.data?.items;
      if (items != null) {
        mainProductList.assignAll(items);
      }
    } else {
      isLoading.value = false;
      showError.value = true;
      if (response.errors?.isNotEmpty == true) {
        errorText.value = response.errors?.first.toString() ?? "Error Found";
      } else {
        errorText.value =
        "Api Error Found with Status Code ${response.statusCode}";
      }
    }
  }


}
