import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({Key? key}) : super(key: key);

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Card(
          margin: const EdgeInsets.all(0),
          elevation: 0,
          color: Colors.white,
          shape: const RoundedRectangleBorder(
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
                  SvgPicture.asset(
                      'assets/icons/back_icc.svg',
                      width: 24,
                      height: 24,
                      semanticsLabel: 'arrow'
                  ),
                  Spacer(),
                  const Text("Categories ",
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
              const SizedBox(height: 15,),
              Container(
                width: double.infinity,
                height: 1,
                margin: EdgeInsets.only(left: 16),
                color: Color(0xff7b7b7b),
              ),
              SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.only(left:16,right: 16,),
                child: Row(
                  children: [
                    const Text("All Result",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: Color(0xff1e1e1e),
                      ),),
                    Spacer(),
                    Visibility(
                      visible: false,
                      child: SvgPicture.asset(
                          'assets/icons/correct.svg',
                          width: 18,
                          height: 18,
                          semanticsLabel: 'arrow'
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                height: 1,
                margin: const EdgeInsets.only(left: 16,top: 10),
                color: const Color(0xff7b7b7b),
              ),
              const SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.only(left:16,right: 16,),
                child: Row(
                  children: [
                    const Text("Shoes",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: Color(0xffF26D25),
                      ),),
                    const Spacer(),
                    Visibility(
                      visible: true,
                      child: SvgPicture.asset(
                          'assets/icons/correct.svg',
                          width: 18,
                          height: 18,
                          semanticsLabel: 'arrow'
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                height: 1,
                margin: EdgeInsets.only(left: 16,top: 10),
                color: Color(0xff7b7b7b),
              ),
              SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.only(left:32,right: 32,),
                child: Row(
                  children: [
                    const Text("Basic Boots",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: Color(0xff1e1e1e),
                      ),),
                    Spacer(),
                    Visibility(
                      visible: false,
                      child: SvgPicture.asset(
                          'assets/icons/correct.svg',
                          width: 18,
                          height: 18,
                          semanticsLabel: 'arrow'
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                height: 1,
                margin: EdgeInsets.only(left: 32,top: 10),
                color: Color(0xff7b7b7b),
              ),
              SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.only(left:32,right: 32,),
                child: Row(
                  children: [
                    const Text("Motorcycle Boots",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: Color(0xff1e1e1e),
                      ),),
                    Spacer(),
                    Visibility(
                      visible: false,
                      child: SvgPicture.asset(
                          'assets/icons/correct.svg',
                          width: 18,
                          height: 18,
                          semanticsLabel: 'arrow'
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                height: 1,
                margin: EdgeInsets.only(left: 32,top: 10),
                color: Color(0xff7b7b7b),
              ),
              SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.only(left:16,right: 16,),
                child: Row(
                  children: [
                    const Text("Home & Garden",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: Color(0xff1e1e1e),
                      ),),
                    Spacer(),
                    Visibility(
                      visible: false,
                      child: SvgPicture.asset(
                          'assets/icons/correct.svg',
                          width: 18,
                          height: 18,
                          semanticsLabel: 'arrow'
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                height: 1,
                margin: EdgeInsets.only(left: 16,top: 10),
                color: Color(0xff7b7b7b),
              ),
              SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.only(left:32,right: 32,),
                child: Row(
                  children: [
                    const Text("Tapestry",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: Color(0xff1e1e1e),
                      ),),
                    const Spacer(),
                    Visibility(
                      visible: false,
                      child: SvgPicture.asset(
                          'assets/icons/correct.svg',
                          width: 18,
                          height: 18,
                          semanticsLabel: 'arrow'
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                height: 1,
                margin: const EdgeInsets.only(left: 32,top: 10),
                color: const Color(0xff7b7b7b),
              ),
              const SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.only(left:32,right: 32,),
                child: Row(
                  children: [
                    const Text("Clay box",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: Color(0xff1e1e1e),
                      ),),
                    Spacer(),
                    Visibility(
                      visible: false,
                      child: SvgPicture.asset(
                          'assets/icons/correct.svg',
                          width: 18,
                          height: 18,
                          semanticsLabel: 'arrow'
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                height: 1,
                margin: const EdgeInsets.only(left: 32,top: 10),
                color: const Color(0xff7b7b7b),
              ),
              const SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.only(left:16,right: 16,),
                child: Row(
                  children: [
                    const Text("Jewelry & Accessories",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: Color(0xff1e1e1e),
                      ),),
                    Spacer(),
                    Visibility(
                      visible: false,
                      child: SvgPicture.asset(
                          'assets/icons/correct.svg',
                          width: 18,
                          height: 18,
                          semanticsLabel: 'arrow'
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                height: 1,
                margin: EdgeInsets.only(left: 16,top: 10),
                color: Color(0xff7b7b7b),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
