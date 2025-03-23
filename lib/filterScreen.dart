import 'package:ecomerce_ozzymart/utils/constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({Key? key}) : super(key: key);

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Card(
          margin: EdgeInsets.all(0),
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            )
          ),
          child:Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Spacer(),
                  const Text("All Filter",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: Color(0xff1e1e1e),
                    ),),
                  Spacer(),
                  SvgPicture.asset(
                      'assets/icons/cancle.svg',
                      width: 24,
                      height: 24,
                      semanticsLabel: 'arrow'
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left:16,right: 16,top: 19 ),
                child: Row(
                  children: [
                    const Text("Delivery options",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: Color(0xff1e1e1e),
                      ),),
                    Spacer(),
                    SvgPicture.asset(
                        'assets/icons/upper.svg',
                        width: 18,
                        height: 18,
                        semanticsLabel: 'arrow'
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left:16,right: 16,top: 6 ),
                child: Row(
                  children: [
                    Card(
                      elevation: 0,
                      margin: EdgeInsets.all(0),
                      color: Color(0xffFFEDE4),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                        side: BorderSide(
                          width: 1,
                          color: Color(0xffF26D25),
                        )
                      ),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12,vertical: 6),
                        child: Text("Free Delevery",
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 12,
                            color: Color(0xffF26D25),
                          ),),
                      ),
                    ),
                    SizedBox(width: 8,),
                    Card(
                      margin: EdgeInsets.all(0),
                      elevation: 0,
                      color: Color(0xffF2F2F2
                      ),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),

                      ),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12,vertical: 6),
                        child: Text("Free Delevery",
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 12,
                            color: Color(0xff7b7b7b),
                          ),),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left:16,right: 16,top: 19 ),
                child: Row(
                  children: [
                    const Text("Catagories",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: Color(0xff1e1e1e),
                      ),),
                    Spacer(),
                    SvgPicture.asset(
                        'assets/icons/upper.svg',
                        width: 18,
                        height: 18,
                        semanticsLabel: 'arrow'
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left:16,right: 16,top: 6 ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Card(
                          elevation: 0,
                          margin: EdgeInsets.all(0),
                          color: Color(0xffFFEDE4),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                              side: BorderSide(
                                width: 1,
                                color: Color(0xffF26D25),
                              )
                          ),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12,vertical: 6),
                            child: Text("Jewelry & Accessories",
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                                color: Color(0xffF26D25),
                              ),),
                          ),
                        ),
                        SizedBox(width: 8,),
                        Card(
                          margin: EdgeInsets.all(0),
                          elevation: 0,
                          color: Color(0xffF2F2F2
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),

                          ),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12,vertical: 6),
                            child: Text("Shoes",
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                                color: Color(0xff7b7b7b),
                              ),),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8,),
                    Row(
                      children: [
                        Card(
                          margin: EdgeInsets.all(0),
                          elevation: 0,
                          color: Color(0xffF2F2F2
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),

                          ),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12,vertical: 6),
                            child: Text("Home and Garden",
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                                color: Color(0xff7b7b7b),
                              ),),
                          ),
                        ),
                        SizedBox(width: 8,),
                        Card(
                          margin: EdgeInsets.all(0),
                          elevation: 0,
                          color: Color(0xffF2F2F2
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),

                          ),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12,vertical: 6),
                            child: Text("See more",
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                                color: Color(0xff1F72D1),
                              ),),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left:16,right: 16,top: 19 ),
                child: Row(
                  children: [
                    const Text("Price",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: Color(0xff1e1e1e),
                      ),),
                    Spacer(),
                    SvgPicture.asset(
                        'assets/icons/upper.svg',
                        width: 18,
                        height: 18,
                        semanticsLabel: 'arrow'
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left:16,right: 16,top: 6 ),
                child: Row(
                  children: [
                    Expanded(child:Container(
                      height: 40,
                      child: Card(
                        elevation: 0,
                        margin: EdgeInsets.all(0),
                        color:Color(0xffF2F2F2),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 4),
                              child: Text("BDT",
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                  color: Color(0xff7b7b7b),
                                ),),

                            ),
                            Flexible(
                              child: TextField(
                                decoration: InputDecoration(
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide(
                                      width: 0.5,
                                      color: Color(0xffF2F2F2),
                                    )

                                  ),
                                  focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(
                                        width: 0.5,
                                        color: Color(0xffF2F2F2),
                                      )

                                  ),
                                  fillColor: Color(0xffF2F2F2),
                                  focusColor:  Color(0xffF2F2F2),
                                  filled: true,
                                  hintText:'min' ,
                                  hintStyle: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12,
                                    color: Color(0xff7b7b7b),
                                  ),
                                ),

                              ),
                            )
                          ],
                        ),
                      ),
                    ), ),
                    SizedBox(width: 8,),
                    Expanded(child:Container(
                      height: 40,
                      child: Card(
                        elevation: 0,
                        margin: EdgeInsets.all(0),
                        color:Color(0xffF2F2F2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 4),
                              child: Text("BDT",
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                  color: Color(0xff7b7b7b),
                                ),),

                            ),
                            Flexible(
                              child: TextField(
                                decoration: InputDecoration(
                                  enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(
                                        width: 0.5,
                                        color: Color(0xffF2F2F2),
                                      )

                                  ),
                                  focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(
                                        width: 0.5,
                                        color: Color(0xffF2F2F2),
                                      )

                                  ),
                                  fillColor: Color(0xffF2F2F2),
                                  focusColor:  Color(0xffF2F2F2),
                                  filled: true,
                                  hintText:'max' ,
                                  hintStyle: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12,
                                    color: Color(0xff7b7b7b),
                                  ),
                                ),

                              ),
                            )
                          ],
                        ),
                      ),
                    ), ),

                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left:16,right: 16,top: 19 ),
                child: Row(
                  children: [
                    const Text("Reviews",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: Color(0xff1e1e1e),
                      ),),
                    Spacer(),
                    SvgPicture.asset(
                        'assets/icons/upper.svg',
                        width: 18,
                        height: 18,
                        semanticsLabel: 'arrow'
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left:16,right: 16,top: 6 ),
                child: Card(
                  margin: EdgeInsets.all(0),
                  elevation: 0,
                  color: Color(0xffF2F2F2
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),

                  ),
                  child:  SvgPicture.asset(
                      'assets/icons/review.svg',
                      semanticsLabel: 'arrow'
                  ),
                ),
              ),
              SizedBox(height: 19,),
              Container(
                height: 8,
                width: double.infinity,
                color: Color(0xffEEEEEE),
              ),
              Padding(
                padding: const EdgeInsets.only(left:16,right: 16,top: 19 ),
                child: Row(
                  children: [
                    const Text("View as",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: Color(0xff1e1e1e),
                      ),),
                    Spacer(),
                    SvgPicture.asset(
                        'assets/icons/upper.svg',
                        width: 18,
                        height: 18,
                        semanticsLabel: 'arrow'
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left:16,right: 16,top: 6 ),
                child: Row(
                  children: [
                    Card(
                      margin: EdgeInsets.all(0),
                      elevation: 0,
                      color: Color(0xffF2F2F2
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),

                      ),
                      child:  Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12,vertical: 6),
                        child: Row(
                          children: [
                            SvgPicture.asset(
                                'assets/icons/list_icc.svg',
                                width: 14,
                                height: 14,
                                semanticsLabel: 'arrow'
                            ),
                            const SizedBox(width: 8,),
                            const Text("List",
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                                color: Color(0xff7b7b7b),
                              ),),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 8,),
                    Card(
                      elevation: 0,
                      margin: EdgeInsets.all(0),
                      color: Color(0xffFFEDE4),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                          side: BorderSide(
                            width: 1,
                            color: Color(0xffF26D25),
                          )
                      ),
                      child:  Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12,vertical: 6),
                        child: Row(
                          children: [
                            SvgPicture.asset(
                                'assets/icons/grid_icc.svg',
                                width: 14,
                                height: 14,
                                semanticsLabel: 'arrow'
                            ),
                            const SizedBox(width: 8,),
                            const Text("Grid",
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                                color: Color(0xffF26D25),
                              ),),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Spacer(),
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  height: 1,
                  width: double.infinity,
                  color: Color(0xffEEEEEE),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left:16,right: 16,top: 16 ,bottom: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Card(
                      margin: EdgeInsets.all(0),
                      elevation: 0,
                      color: Color(0xffF2F2F2
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),

                      ),
                      child:  const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24,vertical: 6),
                        child: Text("Reset",
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: Color(0xff7b7b7b),
                          ),),
                      ),
                    ),
                    SizedBox(width: 8,),
                    Card(
                      elevation: 0,
                      margin: EdgeInsets.all(0),
                      color: Color(0xffF26D25),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),

                      ),
                      child:  Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24,vertical: 6),
                        child: Row(
                          children: const [
                             Text("Show ",
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Colors.white,
                              ),),
                             SizedBox(width: 4,),
                             Text("444,000+",
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Colors.white,
                              ),),
                            SizedBox(width: 4,),
                            Text(" results",
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Colors.white,
                              ),),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
