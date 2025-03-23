import 'package:shared_preferences/shared_preferences.dart';

import '../database/local_database.dart';

class LocalDatabase {

  static final client = AppDatabase();

  getDatabase() {
    return client;
  }
}

class SharedPrefs {
  static late final SharedPreferences instance;

  static Future<SharedPreferences> init() async =>
      instance = await SharedPreferences.getInstance();
}



