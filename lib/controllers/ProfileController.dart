import 'package:get/get_state_manager/src/rx_flutter/rx_disposable.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../models/CartListItems.dart';
import '../repo/auth_repo.dart';
import '../services/api_const.dart';
import '../utils/SharedPref.dart';

class ProfileController extends GetxController implements GetxService {
  final AuthRepo authRepo;

  ProfileController({required this.authRepo});


  CartListItems? _profileData;
  CartListItems? get profileData => _profileData;

  init(){
    loadProfile();
  }


  loadProfile() async {
    var json = await Helper.getUserData(Constants.USERDATA) ;
    var data = cartListItemsFromJson(json);
    _profileData = data ;
    update();
  }

 Future<CartListItems>  getProfile() async {
    var json = await Helper.getUserData(Constants.USERDATA) ;
    var data = cartListItemsFromJson(json);
    return data ;
  }


}