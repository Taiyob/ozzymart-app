import 'package:ecomerce_ozzymart/controllers/ProfileController.dart';
import 'package:ecomerce_ozzymart/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileController>(builder: (profile) {
      return Scaffold(
        appBar: PreferredSize(
            preferredSize: const Size.fromHeight(50),
            child: profileAppBar(context)),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  height: 5,
                  color: const Color(0xffEDEDED),
                ),
                SizedBox(
                  height: 80,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                       // mainAxisAlignment: MainAxisAlignment.center,
                        children: [

                          ClipRRect(
                            borderRadius: BorderRadius.circular(50),
                            child: Image.network(
                              "https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460__340.png",
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 12,),
                           Column(
                             crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                             children: [
                               Padding(
                                padding: const EdgeInsets.only(top: 0.0),
                                child: Text("${profile.profileData?.data?.firstName.toString().capitalizeFirst} ${profile.profileData?.data?.lastName.toString().capitalizeFirst}", style: const TextStyle(
                                    fontSize: 16, color: Colors.black),),

                          ),
                               Padding(
                                 padding: const EdgeInsets.only(top: 0.0),
                                 child: Text("${profile.profileData?.data?.email.toString()}", style: const TextStyle(
                                     fontSize: 12, color: Colors.grey),),
                               )
                             ],
                           ),
                        ],
                      ),
                    ),
                  ),
                ),

                Container(
                  width: double.infinity,
                  height: 5,
                  color: const Color(0xffEDEDED),
                ),
                OptionContainer(context)
              ],
            ),
          ),
        ),
      );
    });
  }

  @override
  void initState() {
    super.initState();
    Get.find<ProfileController>().loadProfile();
  }
}

Widget profileAppBar(BuildContext context) {
  return AppBar(
    elevation: 0.0,
    automaticallyImplyLeading: false,
    titleSpacing: 10,
    centerTitle: false,
    title: const Text(
      "Profile",
      style: TextStyle(fontSize: 16, color: Colors.black),
    ),
    actions: const <Widget>[
      SizedBox(
        width: 12,
      ),
      SizedBox(
        width: 12,
      ),
    ],
  );
}

Widget OptionContainer(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
    child: Column(
      children: [

        InkWell(
          onTap: () {
            Get.toNamed("my-order-page");
          },
          child: Row(
            children: [
              SizedBox(
                  height: 25,
                  width: 22,
                  child: Image.asset(Assets.imagesOrderHistory)),
              const SizedBox(
                width: 10,
              ),
              const Text("Order History", style: TextStyle(
                  fontSize: 14, color: Color(0xff1F2022)
              ),)
            ],
          ),
        )

      ],
    ),
  );
}
