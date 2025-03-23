import 'package:flutter/material.dart';

import 'GridTilesCategory.dart';

class CategoryPage extends StatelessWidget {
  String slug;
  bool isSubList;

  CategoryPage({Key? key, required this.slug, this.isSubList = false})
      : super(key: key);


  @override
  Widget build(BuildContext context) {
    return createListView(context, false);
  }


  Widget createListView(BuildContext context, bool isSubList) {
    return GridView.count(
      crossAxisCount: 3,
//    physics: NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(1.0),
      childAspectRatio: 8.0 / 9.0,
      children: List<Widget>.generate(6, (index) {
        return GridTile(
            child: GridTilesCategory(
              name: "Demo Name",
              imageUrl: "",
              slug: "test slig",
              fromSubProducts: isSubList,
            ));
      }),
    );
  }
}