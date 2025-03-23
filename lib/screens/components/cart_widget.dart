import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecomerce_ozzymart/controllers/cart_controller.dart';
import 'package:ecomerce_ozzymart/database/local_database.dart';
import 'package:ecomerce_ozzymart/models/CartListItems.dart';
import 'package:flutter/material.dart';

import '../../models/PreviousOrderDetails.dart';

Widget cartItem(CartController con, int index, CartItems item ,{isReadOnly = false }) {
  return Container(
    height: 120,
    color: Colors.white,
    margin: const EdgeInsets.symmetric(vertical: 4),
    child: Card(
      elevation: 0,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
       isReadOnly ? Container(): Transform.scale(
          scale: 0.9,
          child: Checkbox(
              visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(12.0),
                ),
              ),
              value: con.selectedIdList.contains(item.id), onChanged: (newValue) {

                con.selectOrRemoveCartItem(item.id.toString());



          }),
        ),
          SizedBox(
            width: 90,
            height: 90,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: CachedNetworkImage(
                imageUrl: item.image ?? "",
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0 , top: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   Text(
                    item.productName ?? "",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    style: const TextStyle(
                        fontWeight: FontWeight.normal, color: Colors.black87),
                  ),
                  // Text(
                  //   "${item.price}",
                  //   style: TextStyle(
                  //       fontWeight: FontWeight.bold,
                  //       color: Colors.black.withOpacity(0.55)),
                  // ),
                  const SizedBox(height: 8,),
                  Row(
                    children: [
                      const Text(
                        "BDT ",
                        style: TextStyle(
                            fontWeight: FontWeight.normal, color: Colors.black ,
                        fontSize: 11),
                      ),
                      Text(
                        "${(1 ) * (item.price ?? 0)}",
                        style: const TextStyle(
                            fontWeight: FontWeight.normal, color: Colors.black),
                      ),
                      const Spacer(),
                      isReadOnly ? Container():  InkWell(
                        onTap: () {

                          if((item.quantity ?? 0 ) > 1){

                            con.updateCartToOnline(item.id.toString(), ((item.quantity ?? 0 ) - 1).toString());


                          }
                        },
                        child: Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(4.0)),
                          child: const Icon(
                            Icons.remove,
                            color: Colors.white,
                            size: 15.0,
                          ),
                        ),
                      ),
                      isReadOnly ? Container(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            "Qty x ${item.quantity}",
                          )):Container(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            "${item.quantity}",
                          )),
                      isReadOnly ? Container(): InkWell(
                        onTap: () {
                          con.updateCartToOnline(item.id.toString(), ((item.quantity ?? 0 ) + 1).toString());
                        },
                        child: Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                              color: Colors.orange,
                              borderRadius: BorderRadius.circular(4.0)),
                          child: const Icon(
                            Icons.add,
                            color: Colors.white,
                            size: 15.0,
                          ),
                        ),
                      ),

                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

Widget oldCartItem(int index, Products? item) {
  return Container(
    color: Colors.white,
    margin: const EdgeInsets.symmetric(vertical: 1),
    child: Card(
      elevation: 0,
      child: Row(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            height: 80,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: CachedNetworkImage(
                imageUrl: item?.image ?? "",
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0 , top: 4),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item?.productName ?? "",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    style: const TextStyle(
                        fontWeight: FontWeight.normal, color: Colors.black87),
                  ),
                  // Text(
                  //   "${item.price}",
                  //   style: TextStyle(
                  //       fontWeight: FontWeight.bold,
                  //       color: Colors.black.withOpacity(0.55)),
                  // ),
                  const SizedBox(height: 5,),
                  Row(
                    children: [
                      const Text(
                        "BDT ",
                        style: TextStyle(
                            fontWeight: FontWeight.normal, color: Colors.black ,
                            fontSize: 11),
                      ),
                      Text(
                        "${(1) * (item?.price ?? 0)}",
                        style: const TextStyle(
                            fontWeight: FontWeight.normal, color: Colors.black),
                      ),
                      const Spacer(),

                    ],
                  ),

                 // Spacer()
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
