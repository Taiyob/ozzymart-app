import 'package:ecomerce_ozzymart/models/ProductListResp.dart';
import 'package:ecomerce_ozzymart/repo/product_repo.dart';
import 'package:ecomerce_ozzymart/utils/Helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class SearchController extends GetxController implements GetxService {
  final ProductRepo productRepo;

  SearchController({required this.productRepo});

  TextEditingController searchTermController = TextEditingController();
  var mainProductList = List<Items>.empty(growable: true).obs;
  var productResp = "".obs;
  var maxPrice = 50000.0;
  var minPrice = 0.0;

  // final Rx<ProductDetailsResp?> productResp = (null as ProductDetailsResp?).obs;
  var isLoading = false.obs;
  var showError = false.obs;
  var errorText = "".obs;

  searchProducts() async {
    var searchTerm = searchTermController.text.toString();
    isLoading.value = true;
    if(searchTerm.isEmpty){
      showCustomToast("Search Text Can't Be Empty");
      return;
    }

    Map<String, Object> qParams = {'limit': "13" , "searchKeywords" : searchTerm , 'minPrice' : minPrice.toInt() ,'maxPrice' : maxPrice.toInt() , };

    var response = await productRepo.searchProducts("1", qParams);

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
