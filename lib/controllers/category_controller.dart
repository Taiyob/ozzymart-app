import 'dart:io';

import 'package:ecomerce_ozzymart/models/PreviousOrderResp.dart';
import 'package:ecomerce_ozzymart/repo/previous_order_repo.dart';
import 'package:get/get.dart';

import '../models/CategoryResponse.dart';
import '../models/PreviousOrderDetails.dart';
import '../models/PreviousOrderDetails.dart';
import '../models/PreviousOrderDetails.dart' as previousOrderModel;
import '../repo/product_repo.dart';

class CategoryController extends GetxController implements GetxService {
  final ProductRepo productRepo;

  CategoryController({required this.productRepo});

  var isLoading = false.obs;
  var showError = false.obs;
  var selectedIndex = 0.obs;

  var errorText = "".obs;
  var categoryList = List<CategoryItem>.empty(growable: true).obs;
  final Rx<CategoryItem?> selectedCategory  = (null as CategoryItem?).obs;

  getCategoryList() async {
    isLoading.value = true;
    var response = await productRepo.fetchCategoryList();

    if (response.isSuccess == true) {
      isLoading.value = false;
      showError.value = false;
      categoryList.assignAll(response.data ?? []);
      if(categoryList.isNotEmpty ){
       selectCateGory(0);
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

  selectCateGory(int index){
    selectedIndex.value = index;
    selectedCategory.value = categoryList[index] ;
  }

}
