import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService extends GetxService {
  late SharedPreferences _prefs;
  
  // Keys
  static const String keyUserName = 'user_name';
  static const String keyIsFirstTime = 'is_first_time';
  
  Future<StorageService> init() async {
    _prefs = await SharedPreferences.getInstance();
    return this;
  }
  
  // User Name
  Future<bool> setUserName(String name) async {
    return await _prefs.setString(keyUserName, name);
  }
  
  String? getUserName() {
    return _prefs.getString(keyUserName);
  }
  
  // First Time Check
  Future<bool> setFirstTime(bool value) async {
    return await _prefs.setBool(keyIsFirstTime, value);
  }
  
  bool isFirstTime() {
    return _prefs.getBool(keyIsFirstTime) ?? true;
  }
  
  // Clear all data
  Future<bool> clearAll() async {
    return await _prefs.clear();
  }
}

