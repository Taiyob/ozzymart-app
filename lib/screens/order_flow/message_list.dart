import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../generated/assets.dart';

class MessageList extends StatefulWidget {
  const MessageList({Key? key}) : super(key: key);

  @override
  State<MessageList> createState() => _MessageListState();
}

class _MessageListState extends State<MessageList> {

  var selectedIndex = 0;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(

          centerTitle: true,
          title: const Text(
            "Message", style: TextStyle(color: Colors.black, fontSize: 16),),
        ),
        backgroundColor: const Color(0xffF2F2F2),
        body: SafeArea(child:
        Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      selectMsgTab(0);
                    },
                    child: Card(
                      elevation: 1,
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),

                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 35, vertical: 10),
                        child: Column(
                          children: [
                            SvgPicture.asset(
                                'assets/icons/order_icon.svg',
                                width: 26,
                                height: 25,
                                color: selectedIndex == 0 ? const Color(
                                    0xffF26D25) : const Color(0xff7b7b7b),
                                semanticsLabel: 'arrow'
                            ),
                            const Text("order",
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Color(0xff1e1e1e),
                              ),),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8,),
                  InkWell(
                    onTap: () {
                      selectMsgTab(1);
                    },
                    child: Card(
                      elevation: 1,
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),

                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10),
                        child: Column(
                          children: [
                            SvgPicture.asset(
                                'assets/icons/promotion_icon.svg',
                                width: 25,
                                height: 25,
                                color: selectedIndex == 1 ? const Color(
                                    0xffF26D25) : const Color(0xff7b7b7b),
                                semanticsLabel: 'arrow'
                            ),
                            const Text("Promotion",
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Color(0xff1e1e1e),
                              ),),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8,),
                  InkWell(
                    onTap: () {
                      selectMsgTab(2);
                    },
                    child: Card(
                      elevation: 1,
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),

                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10),
                        child: Column(
                          children: [
                            SvgPicture.asset(
                                'assets/icons/promotion_icon.svg',
                                width: 25,
                                height: 25,
                                color: selectedIndex == 2 ? const Color(
                                    0xffF26D25) : const Color(0xff7b7b7b),
                                semanticsLabel: 'arrow'
                            ),
                            const Text("Activity",
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Color(0xff1e1e1e),
                              ),),
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(

                  itemBuilder: (BuildContext context, int index) {
                    return ListItem(context);
                  },
                  separatorBuilder: (context, index) =>
                      Divider(height: 1, color: Colors.grey),
                  itemCount: 16),
            )
          ],
        ))
    );
  }

  void selectMsgTab(int index) {
    setState(() {
      selectedIndex = index;
    });
  }
}


Widget ListItem(BuildContext context) {
  return SizedBox(
      width: MediaQuery
          .of(context)
          .size
          .width,
      child: Card(
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(0)
        ),
        margin: const EdgeInsets.all(0),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
          child: Container(
            width: MediaQuery
                .of(context)
                .size
                .width,
            child: Row(
              children: [
                Container(
                  alignment: Alignment.center,
                  height: 44,
                  width: 44,
                  decoration: BoxDecoration(
                    color: Color(0xffE1EFFF),
                    shape: BoxShape.circle,
                    border: Border.all(width: 1,
                        color: Color(0xff00428D)),

                  ),
                  child: SvgPicture.asset(
                      'assets/icons/order_icon.svg',
                      width: 16,
                      height: 15,
                      color: Color(0xff00428D),
                      semanticsLabel: 'arrow'
                  ),
                ),
                SizedBox(width: 8,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: MediaQuery
                          .of(context)
                          .size
                          .width - 80,
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Fusce condimentum massa",
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: Color(0xff1e1e1e),
                            ),),


                          Text("07 Mar",
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                              color: Color(0xffB2B2B2),
                            ),),
                        ],
                      ),
                    ),
                    SizedBox(height: 4,),
                    SizedBox(
                      width: MediaQuery
                          .of(context)
                          .size
                          .width - 70,
                      child: Text(
                        "Fusce condimentum massa,Fusce condimentum massa",
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          color: Color(0xffB2B2B2),
                        ),),
                    ),

                  ],
                )
              ],
            ),
          ),
        ),
      )
  );
}
