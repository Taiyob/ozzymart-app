import 'package:flutter/material.dart';

import 'CircularProgress.dart';
import 'GridTilesCategory.dart';

class ShopHomePage extends StatefulWidget {
  String slug;
  bool isSubList;

  ShopHomePage({Key? key, required this.slug, this.isSubList = false})
      : super(key: key);

  @override
  _ShopHomePageState createState() => _ShopHomePageState();
}

class _ShopHomePageState extends State<ShopHomePage> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      builder: (context, AsyncSnapshot snapshot) {
        switch (snapshot.connectionState) {
          case ConnectionState.none:
          case ConnectionState.waiting:
            return createListView(context);   //CircularProgress();
          default:
            if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            } else {
              return createListView(context);
            }
        }
      },
    );
  }
}

Widget createListView(BuildContext context) {
  return GridView.count(
    crossAxisCount: 3,
    padding: const EdgeInsets.all(1.0),
    childAspectRatio: 8.0 / 9.0,
    children: List<Widget>.generate(4, (index) {
      return GridTile(
          child: GridTilesCategory(
        name: "Demo Name",
        imageUrl: "image",
        slug: "slug",
        fromSubProducts: false,
      ));
    }),
  );
}
