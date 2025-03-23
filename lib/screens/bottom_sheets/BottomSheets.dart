
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/Helper.dart';

addCouponModal(BuildContext context) {
  final TextEditingController _textEditingController = TextEditingController();
  // bool _showClearButton = false;
  // final audioManager = Get.put(AudioController());

  showModalBottomSheet<void>(
      context: context,
      clipBehavior: Clip.antiAlias,
      constraints: BoxConstraints.loose(Size(MediaQuery.of(context).size.width,
          MediaQuery.of(context).size.height * 0.75)),
      // <= this is set to 1/2 of screen size.
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          )),
      builder: (BuildContext context) {
        return Container(
          color: Colors.white,
          height: MediaQuery.of(context).size.height - 80,
          child: Wrap(
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: [
                          SizedBox(
                            width: MediaQuery.of(context).size.width - 80,
                            child: const Text(
                               "Apply Promo Code",
                              maxLines: 2,
                              style: TextStyle(
                                  color: Color(0xff252525),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600),
                              textAlign: TextAlign.start,
                            ),
                          ),

                          const Spacer(),
                          InkWell(
                            onTap: () {
                              Get.back();
                            },
                            child: Image.asset(
                              "assets/images/cross.png",
                              height: 24,
                              width: 24,
                            ),
                          )
                        ],
                      ),
                      const SizedBox(height: 5,),
                      SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: const Text(
                          "A Promo is a combination of letters (case sensitive) and number without space.",
                          maxLines: 2,
                          style: TextStyle(
                              color: Color(0xff1E1E1E),
                              fontSize: 11,
                              fontWeight: FontWeight.normal),
                          textAlign: TextAlign.start,
                        ),
                      ),
                      const SizedBox(
                        height: 32,
                      ),/**/
                      Column(
                        children: [
                          SizedBox(
                            height: 40,
                            child: TextField(
                              onChanged: (value) {},
                              controller:
                              _textEditingController,
                              style: const TextStyle(fontSize: 14),
                              decoration: const InputDecoration(
                                isDense: true,
                                contentPadding: EdgeInsets.all(14),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                      color: Color(0xffF4F4F4), width: 1.0),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                      color: Color(0xffF4F4F4), width: 1.0),
                                ),
                                hintText: 'Enter Code Here',
                                hintStyle: TextStyle(fontSize: 14),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: MediaQuery.of(context).size.width,
                            child: const Text(
                              "Error With Red color ",
                              maxLines: 2,
                              style: TextStyle(
                                  color: Colors.red,
                                  fontSize: 11,
                                  fontWeight: FontWeight.normal),
                              textAlign: TextAlign.start,
                            ),
                          ),
                          const SizedBox(
                            height: 24,
                          ),
                          Container(
                            height: 51.0,
                            margin: const EdgeInsets.symmetric(horizontal: 0.0,vertical: 4),
                            child: TextButton(
                              onPressed: () {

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
                                    borderRadius: BorderRadius.circular(4.0)),
                                child: Container(
                                  alignment: Alignment.center,
                                  child: const Text(
                                    "APPLY",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 5,
                          )
                        ],
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        );
      });
}