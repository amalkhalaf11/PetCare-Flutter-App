import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends GetxController {
  static const String themeKey = 'isDarkMode';
  RxBool isDarkMode = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadTheme();
  }

  void toggleTheme([bool? value]) async {
    if (value != null) {
      isDarkMode.value = value;
    } else {
      isDarkMode.value = !isDarkMode.value;
    }

    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(themeKey, isDarkMode.value);
  }

  void _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    isDarkMode.value = prefs.getBool(themeKey) ?? false;
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
  }
}






// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class ThemeController extends GetxController {
//   static const String themeKey = 'isDarkMode';
//   RxBool isDarkMode = false.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     _loadTheme();
//   }

//   void toggleTheme() async {
//     isDarkMode.value = !isDarkMode.value;
//     Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
//     final prefs = await SharedPreferences.getInstance();
//     prefs.setBool(themeKey, isDarkMode.value);
//   }

//   void _loadTheme() async {
//     final prefs = await SharedPreferences.getInstance();
//     isDarkMode.value = prefs.getBool(themeKey) ?? false;
//     Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
//   }
// }
