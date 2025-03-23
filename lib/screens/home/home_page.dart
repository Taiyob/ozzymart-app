import 'package:ecomerce_ozzymart/controllers/auth_controller.dart';
import 'package:ecomerce_ozzymart/screens/home/tabs/cart_screen.dart';
import 'package:ecomerce_ozzymart/screens/home/tabs/category_screen.dart';
import 'package:ecomerce_ozzymart/screens/home/tabs/home_screen.dart';
import 'package:ecomerce_ozzymart/screens/home/tabs/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/cart_controller.dart';
import '../../services/api_const.dart';
import '../../utils/SharedPref.dart';
import '../auth/login/login.dart';
import '../order_flow/message_list.dart';

class HomePage extends StatefulWidget {
  final int goToPage;

  const HomePage({
    super.key,
    this.goToPage = 0,
  });

  @override
  _HomePageNewState createState() => _HomePageNewState();
}

class _HomePageNewState extends State<HomePage> {
  final List<Widget> viewContainer = [
    HomeScreen(),
    const CategoryScreen(),
    const MessageList(),
    CartScreen(),
    const ProfileScreen()
  ];

  int currentIndex = 0;

  void navigateToScreens(int index) {
    currentIndex = index;
  }

  Future<void> _onItemTapped(int index) async {
    var isUserLoggedIn = await Get.find<AuthController>().checkIfUserLogin();

    if (index == 3) {
      if (isUserLoggedIn) {
        Get.to(CartScreen());
      } else {
        Get.to(LoginScreen());
      }
    } else if (index == 4) {
      if (isUserLoggedIn) {
        setState(() {
          currentIndex = index;
        });
      } else {
        Get.to(LoginScreen());
      }
    } else {
      setState(() {
        currentIndex = index;

        // if(currentIndex == 1){
        //    Get.find<CartController>().getAllCarts();
        // }
        // navigateToScreens(index);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    currentIndex = widget.goToPage;
    setState(() {});
    checkLoadCart();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        // appBar: PreferredSize(
        //     preferredSize: const Size.fromHeight(50),
        //     child: appBarWidget(context)),
        // drawer: DrawerWidget(),
        body: Center(
          child: viewContainer.elementAt(currentIndex),
        ),
        // IndexedStack(
        //   index: currentIndex,
        //   children: viewContainer,
        // ),
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: const Color(0xFFF2F2F2),
          type: BottomNavigationBarType.fixed,
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
                icon: ImageIcon(AssetImage("assets/images/home.png")),
                label: "Home"),
            BottomNavigationBarItem(
                icon:
                    ImageIcon(AssetImage("assets/images/category_abottom.png")),
                label: "Category"),
            BottomNavigationBarItem(
                icon: ImageIcon(AssetImage("assets/images/msg.png")),
                label: "Message"),
            BottomNavigationBarItem(
                icon: ImageIcon(AssetImage("assets/images/cart.png")),
                label: "Cart"),
            BottomNavigationBarItem(
                icon: ImageIcon(AssetImage("assets/images/profile.png")),
                label: "Profile"),
          ],
          currentIndex: currentIndex,
          selectedItemColor: Colors.deepOrange,
          onTap: _onItemTapped,
        ),
      ),
    );
  }

  Future<void> checkLoadCart() async {
    var userID = await Helper.getUserData(Constants.TOKEN);
    if (userID != null) {
      Get.find<CartController>().getCallCartsOnline();
    }
  }
}
