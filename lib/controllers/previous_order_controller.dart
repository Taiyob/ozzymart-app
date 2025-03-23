import 'package:ecomerce_ozzymart/models/PreviousOrderResp.dart';
import 'package:ecomerce_ozzymart/repo/previous_order_repo.dart';
import 'package:get/get.dart';

import '../models/PreviousOrderDetails.dart';
import '../models/PreviousOrderDetails.dart';
import '../models/PreviousOrderDetails.dart' as previousOrderModel;

class PreviousAddressController extends GetxController implements GetxService {
  final PreviousOrderRepo orderRepo;

  PreviousAddressController({required this.orderRepo});

  final Rx<previousOrderModel.Data?> oldOrderDetails = (null as previousOrderModel.Data?).obs;
  var isLoading = false.obs;
  var showError = false.obs;
  var errorText = "".obs;
  var previousOrderList = List<PreviousOrderItem>.empty(growable: true).obs;

  @override
  void onInit() async {
    super.onInit();
    getMyPreviousOrder();
  }

  getMyPreviousOrder() async {
    isLoading(true);

    var response = await orderRepo.getPreviousOrder();

    if (response.isSuccess != false) {
      // data is here
      var list = response.previousOrderItem;
      var newList = list?.reversed ?? [];
      previousOrderList.assignAll(newList ?? []);
    }
    isLoading(false);
  }

  getMyPreviousOrderDetails(String orderID) async {
    print("Getting order data to -> $orderID");
    isLoading(true);

    var response = await orderRepo.getPreviousOrderDetails(orderID);

    if (response.isSuccess != false) {
      // data is here
      var data = response.data;
      oldOrderDetails(data);
    }
    isLoading(false);
  }
}
