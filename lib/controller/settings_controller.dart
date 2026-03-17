import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingsController extends GetxController {
  RxBool isDarkMode = false.obs;
  RxBool notificationsEnabled = true.obs;

  void toggleDarkMode(bool value) {
    isDarkMode.value = value;
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }

  void toggleNotifications(bool value) {
    notificationsEnabled.value = value;
  }

  void logout() {
    // حط هنا كود تسجيل الخروج
    Get.snackbar("Logout", "Logged out successfully");
  }
}
