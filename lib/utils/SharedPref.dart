import 'package:ecomerce_ozzymart/services/local_database.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Helper {
  static String valueSharedPreferences = '';

// Write DATA
  static saveUserData(String key, String value) async {
     await SharedPrefs.instance.setString(key, value);
  }

// Read Data
  static Future getUserData(String key) async {
    return  SharedPrefs.instance.getString(key);
  }
}
