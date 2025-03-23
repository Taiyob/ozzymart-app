import 'dart:convert';

import 'package:ecomerce_ozzymart/screens/home/tabs/cart_screen.dart';
import 'package:ecomerce_ozzymart/services/local_database.dart';
import 'package:ecomerce_ozzymart/utils/Helper.dart';
import 'package:get/get.dart';

import '../database/local_database.dart';
import '../models/CartListItems.dart';
import '../repo/cart_repo.dart';
import '../screens/home/home_page.dart';
import '../services/api_const.dart';
import '../utils/SharedPref.dart';

class CartController extends GetxController implements GetxService  {
  final CartRepo cartRepo;

  CartController({required this.cartRepo});

  final appDB = LocalDatabase().getDatabase();
  var mainCartList = List<CartItemData>.empty(growable: true).obs;
  var selectedIdList = List<String>.empty(growable: true).obs;
  var onlineCartItemList = List<CartItems>.empty(growable: true).obs;
  var cartItemList = List<CartItems>.empty(growable: true).obs;
  RxDouble totalAmount = 0.0.obs;

  var isLoading = false.obs;
  var showError = false.obs;
  var errorText = "".obs;
  var isAll = false.obs;

  toggleSelectAll() {

    isAll.value = !isAll.value;
    selectedIdList.clear();

    if (isAll.value) {
      cartItemList.clear();


      for (var item in onlineCartItemList) {
        selectedIdList.add(item.id.toString());
        cartItemList.add(item);
      }
    }

    updateTotalAmount();

    isAll.refresh();
    onlineCartItemList.refresh();
    cartItemList.refresh();

  }

  addCartToOnline(String productID , {goToCart = false}) async {

    var response = await cartRepo.AddProductInTheCart(productID);

    if (response.isSuccess == true) {
      showCustomToast("Item added to cart");
      if(goToCart){
        Get.to(const HomePage(goToPage: 3,));
      }

    } else {
      showCustomToast("Error", isError: true);
    }
  }

  updateCartToOnline(String productID, String qty) async {
    var response = await cartRepo.updateProductInTheCart(productID, qty);
    if (response.isSuccess == true) {
      getCallCartsOnline();
      showCustomToast("Item Updated.");
    } else {
      showCustomToast("Error", isError: true);
    }
  }

  void selectOrRemoveCartItem(String id) {
    if (selectedIdList.contains(id)) {
      selectedIdList.remove(id);
      cartItemList.removeWhere((element) => element.id == id ); 
      cartItemList.refresh(); 

    } else {
      selectedIdList.add(id);
      var item = onlineCartItemList.firstWhereOrNull((item) => item.id == id);
      if(item != null){
        cartItemList.add(item) ;
      }
    }

    if(selectedIdList.length == onlineCartItemList.length){
      isAll.value = true  ;
    }else {
      isAll.value = false ;
    }

    updateTotalAmount();
    selectedIdList.refresh();
    onlineCartItemList.refresh();
  }


  int getLengthOfCart(){
    cartItemList.refresh() ;
    return cartItemList.length ;

  }

  deleteSelectedCartItem() async {
    List<CartItems> cart = List.empty(growable: true);

    for (var item in selectedIdList) {
      var cartItem = CartItems(
          id: item,
          quantity: 0,
          image: "",
          price: 0,
          productCombinationId: "",
          productName: "");

      cart.add(cartItem);
    }

    Data data = Data(cartItems: cart);

    String json = jsonEncode(data);

    var response = await cartRepo.deleteProductInTheCart(json);

    if (response.isSuccess == true) {
      showCustomToast("Item Deleted");
      getCallCartsOnline();
    } else {
      showCustomToast("Error", isError: true);
    }
  }

  getCallCartsOnline() async {
    isLoading(true);

    var response = await cartRepo.getAllCartItems();

    if (response.isSuccess == true) {
      var cartItems = response.data?.cartItems;
      Helper.saveUserData(Constants.USERID,  response.data!.userId.toString());

      onlineCartItemList.assignAll(cartItems ?? []);
      onlineCartItemList.refresh();
      updateTotalAmount();
      isLoading(false);
    } else {
      isLoading(false);
      showCustomToast("Error ${response.statusCode}", isError: true);
    }
  }

  getAllCarts() async {
    isLoading.value = true;
    var list = await appDB.getAllProducts();
    mainCartList.assignAll(list);
    print("data ${mainCartList.length}");
    updateTotalAmount();
  }

  Future<bool> isProductExist(String pid) async {
    CartItemData? item;

    item = await appDB.isProductExist();
    return item != null ? true : false;
  }

  deleteAllCart() async {
    await appDB.deleteAllSavedCart();
    mainCartList.assignAll(List.empty());
  }

  removeAProduct(CartItemData item) async {
    item = await appDB.deleteAProduct(item.productId);
    mainCartList.remove(item);
  }

  updateTotalAmount() {
    double total = 0.0;
    for (var item in cartItemList) {
      total += ((item.quantity?.toInt() ?? 0) * (item.price?.toInt() ?? 0));
    }
    totalAmount.value = total.toDouble();
    totalAmount.refresh() ;
  }

  updateCartQty(int index, qty) async {
    // save the update
    var item = mainCartList[index];
    try {
      await appDB.updateQty(item.productId, qty);
    } catch (Err) {
      print("ERROR -> ");
    } finally {
      getAllCarts();
    }
  }
}
