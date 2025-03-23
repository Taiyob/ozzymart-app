import 'package:ecomerce_ozzymart/controllers/ProfileController.dart';
import 'package:ecomerce_ozzymart/controllers/auth_controller.dart';
import 'package:ecomerce_ozzymart/controllers/cart_controller.dart';
import 'package:ecomerce_ozzymart/controllers/category_controller.dart';
import 'package:ecomerce_ozzymart/controllers/delivery_addres_controllers.dart';
import 'package:ecomerce_ozzymart/controllers/order_controller.dart';
import 'package:ecomerce_ozzymart/controllers/previous_order_controller.dart';
import 'package:ecomerce_ozzymart/controllers/product_controllers.dart';
import 'package:ecomerce_ozzymart/repo/auth_repo.dart';
import 'package:ecomerce_ozzymart/repo/order_repo.dart';
import 'package:ecomerce_ozzymart/services/remote_services.dart';
import 'package:get/get.dart';

import '../controllers/Search_controllers.dart';
import '../controllers/product_details_controllers.dart';
import '../repo/Address_repo.dart';
import '../repo/cart_repo.dart';
import '../repo/previous_order_repo.dart';
import '../repo/product_repo.dart';

Future<void> init() async {
  // final sharedPreferences = await SharedPreferences.getInstance();
  // Get.lazyPut(() => sharedPreferences);
  Get.lazyPut(() => RemoteServices());
  // Core
  Get.lazyPut(() => ProductRepo(remoteServices: Get.find()));
  Get.lazyPut(() => AuthRepo(remoteServices: Get.find()));
  Get.lazyPut(() => CartRepo(remoteServices: Get.find()));
  Get.lazyPut(() => DeliveryAddressRepo(remoteServices: Get.find()));
  Get.lazyPut(() => OrderRepo(remoteServices: Get.find()));
  Get.lazyPut(() => DeliveryAddressRepo(remoteServices: Get.find()));
  Get.lazyPut(() => PreviousOrderRepo(remoteServices: Get.find()));
  // Controller
  Get.lazyPut(() => CartController(cartRepo: Get.find()));
  Get.lazyPut(() => ProductController(productRepo: Get.find()));
  Get.lazyPut(() => ProductDetailsController(productRepo: Get.find()));
  Get.lazyPut(() => AuthController(authRepo: Get.find()));
  Get.lazyPut(() => DeliveryAddressController(addressRepo: Get.find()));
  Get.lazyPut(() => OrderController(orderRepo: Get.find()));
  Get.lazyPut(() => PreviousAddressController(orderRepo: Get.find()));
  Get.lazyPut(() => CategoryController(productRepo: Get.find()));
  Get.lazyPut(() => SearchController( productRepo: Get.find()));
  Get.lazyPut(() => ProfileController( authRepo: Get.find()));

  // conteoler

}
