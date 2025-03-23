import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecomerce_ozzymart/controllers/category_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../ProductScreen.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({Key? key}) : super(key: key);

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  var controller = Get.find<CategoryController>();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // executes after build
      controller.selectedIndex.value = 0;
      controller.getCategoryList();
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        return Row(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              width: MediaQuery.of(context).size.width / 3.5,
              color: Colors.white,
              child: ListView.builder(
                  itemCount: controller.categoryList.length, // 0
                  itemBuilder: (BuildContext context, int index) {
                    var item = controller.categoryList[index];
                    return InkWell(
                      onTap: () {
                        controller.selectedIndex.value = index;
                        controller.selectCateGory(index);
                      },
                      child: Container(
                        color: index == controller.selectedIndex.value
                            ? Colors.white
                            : Colors.black26,
                        child: ListTile(
                            title: Text(" ${item.name}",
                                style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                    color:
                                        index == controller.selectedIndex.value
                                            ? Colors.deepOrange
                                            : Colors.black54),
                                textAlign: TextAlign.start)),
                      ),
                    );
                  }),
            ),
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              width: (MediaQuery.of(context).size.width / 3) * 2,
              child: GridView.builder(
                itemCount:
                    controller.selectedCategory.value?.categories?.length ?? 0,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
                itemBuilder: (BuildContext context, int index) {
                  var item = controller.selectedCategory.value?.categories
                      ?.elementAt(index);
                  return Card(
                    child: InkWell(
                      onTap: () {
                        Get.to(ProductScreen(
                          fromCategory: true,
                          categoryName: "${item?.id.toString()}",
                        ));
                      },
                      child: Column(
                        children: [
                          CachedNetworkImage(
                            width: 50,
                            height: 50,
                            imageUrl: item?.icon ?? "",
                            placeholder: (context, url) =>
                                const CircularProgressIndicator(),
                            errorWidget: (context, url, error) =>
                                const Icon(Icons.error),
                          ),
                          Text(
                            item?.title ?? "",
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                fontSize: 11, color: Colors.black),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      }),
    );
  }
}
