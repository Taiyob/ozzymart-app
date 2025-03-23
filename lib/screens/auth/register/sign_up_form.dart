import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:ecomerce_ozzymart/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../models/AddressResp.dart';
import '../../../utils/constants.dart';
import '../../../utils/size_config.dart';
import '../login/sign_form.dart';

class SignUpForm extends StatefulWidget {
  @override
  _SignUpFormState createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final _formKey = GlobalKey<FormState>();
  String? email;
  String? password;
  String? conform_password;
  bool remember = false;
  String? selectedValue;
  String? fname;

  String? lname;

  String? phone;

  String countryID = "";

  String divisionID = "";

  String disctrictID = "";

  String postOfficeID = "";

  String postOfficeName = "";

  String zipCode = "4040";

  final List<String?> errors = [];
  var controller = Get.find<AuthController>();

  void addError({String? error}) {
    if (!errors.contains(error)) {
      setState(() {
        errors.add(error);
      });
    }
  }

  void removeError({String? error}) {
    if (errors.contains(error)) {
      setState(() {
        errors.remove(error);
      });
    }
  }



  @override
  void initState() {
    super.initState();
    controller.getCountries();
  }


  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(builder: (auth) {
      return Form(
        key: _formKey,
        child: Column(
          children: [
            buildNameFormField(),
            SizedBox(height: getProportionateScreenHeight(20)),
            buildPhoneFormField(),
            SizedBox(height: getProportionateScreenHeight(20)),
            buildEmailFormField(),
            SizedBox(height: getProportionateScreenHeight(20)),
            buildPasswordFormField(),
            SizedBox(height: getProportionateScreenHeight(20)),
            buildConformPassFormField(),
            // FormError(errors: errors),
            SizedBox(height: getProportionateScreenHeight(20)),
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
                  width: (MediaQuery.of(context).size.width - 80) / 2,
                  child: DropDownWidget(
                    hint: "Division",
                    text: "Division",
                    type: 'Division',
                    list: auth.divisionList,
                    onPress: selectDivision,
                  ),
                ),
                SizedBox(
                  width: (MediaQuery.of(context).size.width - 80) / 2,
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
            SizedBox(height: getProportionateScreenHeight(40)),
            SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    final form = _formKey.currentState; // this is your GlobalKey<FormState> that you specified and set to the key of your Form Widget.
                    if(form?.validate() == true ){
                      form?.save();
                      controller.userRegister(
                          email.toString(),
                          password.toString(),
                          fname.toString(),
                          lname.toString(),
                          phone.toString(),
                          countryID.toString(),
                          divisionID.toString(),
                          disctrictID.toString(),
                          postOfficeID.toString(),
                          postOfficeName.toString());
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    primary: kPrimaryColor,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22)), // <-- Radius
                  ),
                  child: auth.isLoading.value ? const SizedBox(height: 22 , width:  22 , child:
                    CircularProgressIndicator(
                      color: Colors.white,
                    ),) : const Text(
                    'Continue',
                    style: TextStyle(fontSize: 18),
                  ) ,
                ))
          ],
        ),
      );
    });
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
    selectedValue = id;
    postOfficeName = name;
    //Get.find<AuthController>().getPoliceStation(id);
  }

  TextFormField buildConformPassFormField() {
    return TextFormField(
      obscureText: true,
      onSaved: (newValue) => conform_password = newValue,
      onChanged: (value) {
        if (value.isNotEmpty) {
          removeError(error: kPassNullError);
        } else if (value.isNotEmpty && password == conform_password) {
          removeError(error: kMatchPassError);
        }
        conform_password = value;
      },
      validator: (value) {
        if (value!.isEmpty) {
          addError(error: kPassNullError);
          return "";
        } else if ((password != value)) {
          addError(error: kMatchPassError);
          return "";
        }
        return null;
      },
      decoration: InputDecoration(
        contentPadding:
            const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        isDense: true,
        labelText: "Confirm Password",
        hintText: "Re-enter your password",
        // If  you are using latest version of flutter then lable text and hint text shown like this
        // if you r using flutter less then 1.20.* then maybe this is not working properly
        labelStyle: const TextStyle(color: Colors.grey),
        floatingLabelStyle: const TextStyle(color: kPrimaryColor),
        // labelStyle: const TextStyle(color: kPrimaryColor),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(color: kPrimaryColor),
        ),
        floatingLabelBehavior: FloatingLabelBehavior.auto,
        suffixIcon: const CustomSurffixIcon(svgIcon: "assets/icons/Lock.svg"),
      ),
    );
  }

  TextFormField buildPasswordFormField() {
    return TextFormField(
      obscureText: true,
      onSaved: (newValue) => password = newValue,
      onChanged: (value) {
        if (value.isNotEmpty) {
          removeError(error: kPassNullError);
        } else if (value.length >= 8) {
          removeError(error: kShortPassError);
        }
        password = value;
      },
      validator: (value) {
        if (value!.isEmpty) {
          addError(error: kPassNullError);
          return "";
        } else if (value.length < 8) {
          addError(error: kShortPassError);
          return "";
        }
        return null;
      },
      decoration: InputDecoration(
        contentPadding:
            const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        isDense: true,
        labelText: "Password",
        hintText: "Enter your password",
        labelStyle: const TextStyle(color: Colors.grey),
        floatingLabelStyle: const TextStyle(color: kPrimaryColor),
        // labelStyle: const TextStyle(color: kPrimaryColor),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(color: kPrimaryColor),
        ),
        // If  you are using latest version of flutter then lable text and hint text shown like this
        // if you r using flutter less then 1.20.* then maybe this is not working properly
        floatingLabelBehavior: FloatingLabelBehavior.auto,
        suffixIcon: const CustomSurffixIcon(svgIcon: "assets/icons/Lock.svg"),
      ),
    );
  }

  TextFormField buildEmailFormField() {
    return TextFormField(
      keyboardType: TextInputType.emailAddress,
      onSaved: (newValue) => email = newValue,
      onChanged: (value) {
        if (value.isNotEmpty) {
          removeError(error: kEmailNullError);
        } else if (emailValidatorRegExp.hasMatch(value)) {
          removeError(error: kInvalidEmailError);
        }
        return;
      },
      validator: (value) {

        return null;
      },
      decoration: InputDecoration(
        contentPadding:
            const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        isDense: true,
        labelText: "Email",
        hintText: "Enter your email",
        labelStyle: const TextStyle(color: Colors.grey),
        floatingLabelStyle: const TextStyle(color: kPrimaryColor),
        // labelStyle: const TextStyle(color: kPrimaryColor),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(color: kPrimaryColor),
        ),
        floatingLabelBehavior: FloatingLabelBehavior.auto,
        suffixIcon: const CustomSurffixIcon(svgIcon: "assets/icons/Mail.svg"),
      ),
    );
  }

  Widget buildNameFormField() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          width: MediaQuery.of(context).size.width - 80 / 2,
          child: TextFormField(
            expands: false,
            maxLines: null,
            minLines: null,
            keyboardType: TextInputType.name,
            onSaved: (newValue) => fname = newValue,
            onChanged: (value) {
              if (value.isNotEmpty) {
                removeError(error: kNamelNullError);
              }
              return;
            },
            validator: (value) {
              if (value!.isEmpty) {
                addError(error: kNamelNullError);
                return "";
              }
              return null;
            },
            decoration: InputDecoration(
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
              isDense: true,
              labelText: "First Name",
              hintText: "First Name",
              labelStyle: const TextStyle(color: Colors.grey),
              floatingLabelStyle: const TextStyle(color: kPrimaryColor),
              // labelStyle: const TextStyle(color: kPrimaryColor),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
                borderSide: const BorderSide(color: Colors.grey),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
                borderSide: const BorderSide(color: kPrimaryColor),
              ),
              floatingLabelBehavior: FloatingLabelBehavior.auto,
              suffixIcon:
                  const CustomSurffixIcon(svgIcon: "assets/icons/UserIcon.svg"),
            ),
          ),
        ),
        SizedBox(height: getProportionateScreenHeight(20)),
        SizedBox(
          width: MediaQuery.of(context).size.width - 80 / 2,
          child: TextFormField(
            expands: false,
            maxLines: null,
            minLines: null,
            keyboardType: TextInputType.name,
            onSaved: (newValue) => lname = newValue,
            onChanged: (value) {
              if (value.isNotEmpty) {
                removeError(error: kNamelNullError);
              }
              return;
            },
            validator: (value) {
              if (value!.isEmpty) {
                addError(error: kNamelNullError);
                return "";
              }
              return null;
            },
            decoration: InputDecoration(
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
              isDense: true,
              labelText: "Last Name",
              hintText: "Last Name",
              labelStyle: const TextStyle(color: Colors.grey),
              floatingLabelStyle: const TextStyle(color: kPrimaryColor),
              // labelStyle: const TextStyle(color: kPrimaryColor),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
                borderSide: const BorderSide(color: Colors.grey),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
                borderSide: const BorderSide(color: kPrimaryColor),
              ),
              floatingLabelBehavior: FloatingLabelBehavior.auto,
              suffixIcon:
                  const CustomSurffixIcon(svgIcon: "assets/icons/UserIcon.svg"),
            ),
          ),
        )
      ],
    );
  }

  TextFormField buildPhoneFormField() {
    return TextFormField(
      keyboardType: TextInputType.phone,
      onSaved: (newValue) => phone = newValue,
      onChanged: (value) {
        if (value.isNotEmpty) {
          removeError(error: kEmailNullError);
        } else if (emailValidatorRegExp.hasMatch(value)) {
          removeError(error: kInvalidEmailError);
        }
        return;
      },
      validator: (value) {
        if (value!.isEmpty) {
          addError(error: kPhoneNumberNullError);
          return "";
        }
        return null;
      },
      decoration: InputDecoration(
        contentPadding:
            const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        isDense: true,
        labelText: "Phone",
        hintText: "Phone Number",
        labelStyle: const TextStyle(color: Colors.grey),
        floatingLabelStyle: const TextStyle(color: kPrimaryColor),
        // labelStyle: const TextStyle(color: kPrimaryColor),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(color: kPrimaryColor),
        ),
        floatingLabelBehavior: FloatingLabelBehavior.auto,
        suffixIcon: const CustomSurffixIcon(svgIcon: "assets/icons/Phone.svg"),
      ),
    );
  }
}

class DropDownWidget extends StatefulWidget {
  final String hint;
  final String text;
  final String type;
  final List<AddressItem> list;
  final Function(String i, String id, String price) onPress;

  DropDownWidget(
      {super.key,
      required this.hint,
      required this.text,
      required this.type,
      required this.list,
      required this.onPress});

  @override
  State<DropDownWidget> createState() => _DropDownWidgetState();
}

class _DropDownWidgetState extends State<DropDownWidget> {
  var controller = Get.find<AuthController>();

  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: DropdownButtonFormField2<String>(
        isDense: true,
        isExpanded: true,
        decoration: InputDecoration(
          // Add Horizontal padding using menuItemStyleData.padding so it matches
          // the menu padding when button's width is not specified.
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          // Add more decoration..
        ),
        hint: Text(
          widget.hint.toString(),
          style: const TextStyle(fontSize: 14),
        ),
        items: widget.list
            .map((item) => DropdownMenuItem<String>(
                  value: "${item.id}_${item.name}_${item.charge}",
                  child: Text(
                    item.name.toString(),
                    style: const TextStyle(
                      fontSize: 14,
                    ),
                  ),
                ))
            .toList(),
        validator: (value) {
          if (value == null) {
            return 'Please select';
          }
          return null;
        },
        onChanged: (value) {
          //Do something when selected item is changed.

          var id = value?.split("_")[0].toString();
          var name = value?.split("_")[1].toString();
          var price = value?.split("_")[2].toString();
          widget.onPress(id.toString(), name.toString(), price.toString());
        },
        onSaved: (value) {
          // selectedValue = value.toString();
          //  print(value);
        },
        buttonStyleData: const ButtonStyleData(
          padding: EdgeInsets.only(right: 8),
        ),
        iconStyleData: const IconStyleData(
          icon: Icon(
            Icons.arrow_drop_down,
            color: Colors.black45,
          ),
          iconSize: 24,
        ),
        dropdownStyleData: DropdownStyleData(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        menuItemStyleData: const MenuItemStyleData(
          padding: EdgeInsets.symmetric(horizontal: 16),
        ),
      ),
    );
  }
}
