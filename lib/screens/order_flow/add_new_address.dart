import 'dart:convert';
import 'dart:ffi';

import 'package:ecomerce_ozzymart/controllers/delivery_addres_controllers.dart';
import 'package:ecomerce_ozzymart/utils/Helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../controllers/auth_controller.dart';
import '../../utils/size_config.dart';
import '../auth/register/sign_up_form.dart';
import 'delivery_address.dart';

class AddNewAddress extends StatefulWidget {
  AddNewAddress({Key? key}) : super(key: key);


  @override
  State<AddNewAddress> createState() => _AddNewAddressState();
}

class _AddNewAddressState extends State<AddNewAddress> {

  String countryID = "";
  String divisionID = "";
  String disctrictID = "";
  String postOfficeID = "";
  String postOfficeName = "";
  String zipCode = "4040";
  int deliveryAddressType = 1 ;
  bool isChecked = true ;

  TextEditingController addressLineCont = TextEditingController();
  TextEditingController postOfficeCont = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: GetBuilder<DeliveryAddressController>(builder: (deliverController) {
          return GetBuilder<AuthController>(builder: (auth) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Delivery Information",
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      fontSize: 14,
                      color: Colors.black,
                    ),),
                  const SizedBox(height: 8,),
                  DropDownWidget(
                    hint: "Country",
                    text: "Country",
                    type: 'country',
                    list: auth.countryList,
                    onPress: selectCountry,
                  ),
                  SizedBox(height: getProportionateScreenHeight(20)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: (MediaQuery
                            .of(context)
                            .size
                            .width - 80) / 2,
                        child: DropDownWidget(
                          hint: "Division",
                          text: "Division",
                          type: 'Division',
                          list: auth.divisionList,
                          onPress: selectDivision,
                        ),
                      ),
                      SizedBox(
                        width: (MediaQuery
                            .of(context)
                            .size
                            .width - 80) / 2,
                        child: auth.districtList.isNotEmpty
                            ? DropDownWidget(
                          hint: "District",
                          text: "District",
                          type: 'district',
                          list: auth.districtList,
                          onPress: selectDistricts,
                        )
                            : Container(),
                      )
                    ],
                  ),
                  SizedBox(height: getProportionateScreenHeight(20)),
                  auth.policeStationList.isNotEmpty
                      ? DropDownWidget(
                    hint: "Police Station",
                    text: "Police Station",
                    type: 'Police Station',
                    list: auth.policeStationList,
                    onPress: selectPoliceStation,
                  )
                      : Container(),
                  SizedBox(height: getProportionateScreenHeight(10)),
                  const Text("Post Office",
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      fontSize: 14,
                      color: Colors.black,
                    ),),
                  const SizedBox(height: 4,),
                   SizedBox(
                    height: 48,
                    child: TextField(
                      controller: postOfficeCont,
                      textAlign: TextAlign.start,
                      textAlignVertical: TextAlignVertical.bottom,
                      style: const TextStyle(color: Colors.black,
                        fontWeight: FontWeight.w200,
                        fontSize: 14,
                      ),
                      decoration: const InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              width: 1,
                              color: Color(0xffE8E8E8)),),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              width: 1,
                              color: Color(0xffE8E8E8)),),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              width: 1,
                              color: Color(0xffE8E8E8)),),
                        disabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              width: 1,
                              color: Color(0xffE8E8E8)),),
                        hintText: "Post Office",
                        hintStyle:
                        TextStyle(color: Color(0xff454545),

                          fontWeight: FontWeight.w200,
                          fontSize: 14,
                        ),

                      ),
                    ),
                  ),
                  const SizedBox(height: 8,),
                  const Text("Address Line 1",
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      fontSize: 14,
                      color: Colors.black,
                    ),

                  ),
                  const SizedBox(height: 4,),
                   SizedBox(

                    child: TextField(
                      controller: addressLineCont,
                      textAlign: TextAlign.start,
                      textAlignVertical: TextAlignVertical.bottom,
                      style: const TextStyle(color: Colors.black,
                        fontWeight: FontWeight.w200,
                        fontSize: 14,
                      ),
                      decoration: const InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              width: 1,
                              color: Color(0xffE8E8E8)),),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              width: 1,
                              color: Color(0xffE8E8E8)),),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              width: 1,
                              color: Color(0xffE8E8E8)),),
                        disabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              width: 1,
                              color: Color(0xffE8E8E8)),),
                        hintText: "Address",
                        hintStyle: TextStyle(color: Color(0xff454545),

                          fontWeight: FontWeight.w200,
                          fontSize: 14,
                        ),

                      ),
                      minLines: 2,
                      maxLines: 10,
                    ),
                  ),
                  const SizedBox(height: 8,),
                  Row(
                    children: [
                      const Text("Set as default delivery address",
                        style: TextStyle(
                          fontWeight: FontWeight.normal,
                          fontSize: 14,
                          color: Colors.black,
                        ),),
                      const Spacer(),
                      Checkbox(value: isChecked, onChanged: (bool? value) {


                        isChecked = value! ;


                          if(value == true ){
                            deliveryAddressType = 1 ;
                          }else {
                            deliveryAddressType = 0 ;
                          }
                          setState(() {


                          });

                      },),
                    ],
                  ),
                  Container(
                    height: 51.0,
                    margin: const EdgeInsets.symmetric(
                        horizontal: 16.0, vertical: 4),
                    child: TextButton(
                      onPressed: () {

                        if(countryID.isNotEmpty && disctrictID.isNotEmpty
                            && divisionID.isNotEmpty && postOfficeID.isNotEmpty
                                && postOfficeCont.text.toString().isNotEmpty && addressLineCont.text.isNotEmpty &&
                            !deliverController.loading){

                          var body = json.encode({

                            "countryId":  countryID,
                            "divisionId": divisionID,
                            "districtId": disctrictID,
                            "policeStationId": postOfficeID,
                            "postOffice": postOfficeCont.text.toString(),
                            "zipcode":3500,
                            "addressLine": addressLineCont.text.toString(),
                            "addressType": deliveryAddressType

                          });

                          Get.find<DeliveryAddressController>().addNewAddress(body);

                        }else {
                            showCustomToast("Fill Up The From");
                        }




                        //  Get.to( DeliveryAddress());
                      },
                      child: Ink(
                        decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xffFF8A4A),
                                Color(0xffD64B00)
                              ],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                            borderRadius: BorderRadius.circular(25.0)),
                        child: Container(
                          constraints: const BoxConstraints(
                              maxWidth: 300.0, minHeight: 50.0),
                          alignment: Alignment.center,
                          child: deliverController.loading ?  const SizedBox(height: 16 , width : 16 , child: CircularProgressIndicator()) :
                          const Text(
                            "Save",
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          });
        }),
      ),
    );
  }

  void selectCountry(String id, String name, String price) {
    Get.find<AuthController>().getDivisions(id);
    countryID = id;
  }

  void selectDivision(String id, String name, String price) {
    divisionID = id;
    Get.find<AuthController>().clearDistricts();
    Get.find<AuthController>().getDistricts(id);
  }

  void selectDistricts(String id, String name, String price) {
    disctrictID = id;
    Get.find<AuthController>().clearPoliceStation();
    Get.find<AuthController>().getPoliceStation(id);
  }

  void selectPoliceStation(String id, String name, String price) {
    postOfficeID = id;
    postOfficeName = name;
    //Get.find<AuthController>().getPoliceStation(id);
  }


}


Widget textFeild(String title) {
  return SizedBox(
    height: 48,
    child: TextField(
      textAlign: TextAlign.start,
      textAlignVertical: TextAlignVertical.bottom,
      style: const TextStyle(color: Colors.black,
        fontWeight: FontWeight.w200,
        fontSize: 14,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(
              width: 1,
              color: Color(0xffE8E8E8)),),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(
              width: 1,
              color: Color(0xffE8E8E8)),),
        errorBorder: const OutlineInputBorder(
          borderSide: BorderSide(
              width: 1,
              color: Color(0xffE8E8E8)),),
        disabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(
              width: 1,
              color: Color(0xffE8E8E8)),),
        hintText: title,
        hintStyle:
        const TextStyle(color: Color(0xff454545),

          fontWeight: FontWeight.w200,
          fontSize: 14,
        ),

      ),
    ),
  );
}