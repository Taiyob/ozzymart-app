import 'package:ecomerce_ozzymart/screens/ProductScreen.dart';
import 'package:ecomerce_ozzymart/screens/SamplePay.dart';
import 'package:ecomerce_ozzymart/screens/auth/login/login.dart';
import 'package:ecomerce_ozzymart/screens/home/home_page.dart';
import 'package:ecomerce_ozzymart/screens/my_orders/PreviousOrderDetails.dart';
import 'package:ecomerce_ozzymart/screens/my_orders/PreviousOrderList.dart';
import 'package:ecomerce_ozzymart/screens/order_flow/add_new_address.dart';
import 'package:ecomerce_ozzymart/screens/order_flow/delivery_address.dart';
import 'package:ecomerce_ozzymart/screens/order_flow/message_list.dart';
import 'package:ecomerce_ozzymart/screens/order_flow/order_confirmation.dart';
import 'package:ecomerce_ozzymart/screens/order_flow/payment_staus.dart';
import 'package:ecomerce_ozzymart/screens/products/ProductsDetails.dart';
import 'package:ecomerce_ozzymart/searchProductScreen.dart';
import 'package:ecomerce_ozzymart/services/local_database.dart';
import 'package:ecomerce_ozzymart/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'categoryScreen.dart';
import 'filterScreen.dart';
import 'services/lazy_init.dart' as di;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); // most important
  await SharedPrefs.init();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
        title: 'OzzyMart',
        theme: theme(context),
        initialRoute: "/homepage",

        getPages: [
          GetPage(name: '/category_screen', page: () => const CategoryScreen()),
          GetPage(name: '/filter_screen', page: () => const FilterScreen()),
          GetPage(name: '/search_product_list', page: () => const SearchProductList()),
          GetPage(name: '/message_list', page: () => const MessageList()),
          GetPage(name: '/payment_status', page: () => const PaymentStatus()),
          GetPage(name: '/add_new_address', page: () =>  AddNewAddress()),
          GetPage(name: '/delivery_address', page: () =>  DeliveryAddress()),
          GetPage(name: '/order_confirmation', page: () =>  OrderConfirmation()),
          GetPage(name: '/p', page: () => ProductScreen(fromCategory: false, )),
          GetPage(name: '/login', page: () => LoginScreen()),
          GetPage(name: '/product-screen', page: () => Get.arguments ?? ProductDetails(productID: Get.parameters['pid']!)),
          GetPage(name: '/my-order-page', page: () =>  PreviousOrderList()),
          GetPage(name: '/homepage', page: () =>  HomePage()),
          GetPage(name: '/my-order-details', page: () => Get.arguments ?? PreviousOrderDetails(orderID: Get.parameters['pid']!))
        ]);
  }
}
