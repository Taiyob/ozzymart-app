import 'package:ecomerce_ozzymart/controllers/auth_controller.dart';
import 'package:ecomerce_ozzymart/screens/auth/login/login.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class DrawerWidget extends StatefulWidget {

  const DrawerWidget({super.key});

  @override
  _DrawerWidgetState createState() => _DrawerWidgetState();
}

class _DrawerWidgetState extends State<DrawerWidget> {
  @override
  Widget build(BuildContext context) {
    Get.find<AuthController>().checkIfUserLogin();

    return GetBuilder<AuthController>(builder: (auth) {
      return SizedBox(
        width: MediaQuery.of(context).size.width * 0.65,
        child: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: <Widget>[
              _createDrawerHeader(),
              _createDrawerItem(
                  icon: Icons.home, text: 'Home', onTap: () => {}),
              _createDrawerItem(
                  icon: Icons.favorite_border,
                  text: 'Wish List',
                  onTap: () => {}),
              _createDrawerItem(
                  icon: Icons.call, text: 'Contact Us', onTap: () => {}),
              _createDrawerItem(
                  icon: FontAwesomeIcons.user,
                  text: auth.isUserLoggedIn ? "Sign Out" : "Sign In",
                  onTap: () => {
                        if (auth.isUserLoggedIn)
                          {Get.off(LoginScreen())}
                        else
                          {Get.to(LoginScreen())}
                      }),
            ],
          ),
        ),
      );
    });
  }
}

Widget _createDrawerHeader() {
  return DrawerHeader(
      margin: EdgeInsets.zero,
      padding: EdgeInsets.zero,
      child: Stack(children: <Widget>[
        Container(
          padding: EdgeInsets.all(20),
          child: Center(
            child: Image.asset(
              'assets/images/ecom_logo.png',
              width: 130,
              height: 130,
            ),
          ),
        ),
        const Positioned(
            bottom: 12.0,
            left: 16.0,
            child: Text("",
                style: TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 10.0,
                    fontWeight: FontWeight.w500))),
      ]));
}

Widget _createDrawerItem(
    {required IconData icon,
    required String text,
    required GestureTapCallback onTap}) {
  return ListTile(
    title: Row(
      children: <Widget>[
        Icon(
          icon,
          color: Color(0xFF808080),
        ),
        Padding(
          padding: EdgeInsets.only(left: 15.0),
          child: Text(
            text,
            style: TextStyle(color: Color(0xFF484848)),
          ),
        )
      ],
    ),
    onTap: onTap,
  );
}
