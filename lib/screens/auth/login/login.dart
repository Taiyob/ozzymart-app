import 'package:ecomerce_ozzymart/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import '../../../utils/constants.dart';
import '../../../utils/size_config.dart';
import '../../common/socal_card.dart';
import '../register/register.dart';
import 'sign_form.dart';

class LoginScreen extends StatelessWidget {
  static String routeName = "/sign_in";
  final emailController = TextEditingController();
  final passController = TextEditingController();
  var controller = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    emailController.text = ""; //"omar123@ozzymart.com";
    passController.text = ""; //"omar123@ozzymart.com";

    SizeConfig().init(context);
    return Scaffold(
        appBar: AppBar(
          title: const Text("Sign In"),
        ),
        body: Obx(() {
          return ModalProgressHUD(
              inAsyncCall: controller.isLoading.value,
              child: SafeArea(
                child: SizedBox(
                  width: double.infinity,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: getProportionateScreenWidth(20)),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          SizedBox(height: SizeConfig.screenHeight * 0.04),
                          Text(
                            "Welcome Back",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: getProportionateScreenWidth(28),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text(
                            "Sign in with your email and password  \nor continue with social media",
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: SizeConfig.screenHeight * 0.08),
                          SignForm(),
                          SizedBox(height: SizeConfig.screenHeight * 0.08),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SocalCard(
                                icon: "assets/icons/google-icon.svg",
                                press: () {},
                              ),
                              SocalCard(
                                icon: "assets/icons/facebook-2.svg",
                                press: () {},
                              ),
                              SocalCard(
                                icon: "assets/icons/twitter.svg",
                                press: () {},
                              ),
                            ],
                          ),
                          SizedBox(height: getProportionateScreenHeight(20)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Don’t have an account? ",
                                style: TextStyle(
                                    fontSize: getProportionateScreenWidth(16)),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Get.to(() => SignUpScreen());
                                },
                                child: Text(
                                  "Sign Up",
                                  style: TextStyle(
                                      fontSize: getProportionateScreenWidth(16),
                                      color: kPrimaryColor),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ));
        }));
  }
}
