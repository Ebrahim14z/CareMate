// import 'package:caremate/core/constant/apptheme.dart';
// import 'package:caremate/core/services/services.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class MyLocalLanguageController extends GetxController {
//   MyServices Myservices = Get.find();
//   Locale? language;
//   ThemeData? themeData = English;
//   changelanguage(String langcood) {
//     Locale locale = Locale(langcood);
//     Myservices.sharedpreferance.setString("lang", langcood);
//     themeData = langcood == "ar" ? Arabic : English;
//     Get.updateLocale(locale);
//   }

//   @override
//   void onInit() {
//     String? check = Myservices.sharedpreferance.getString("lang");
//     if (check == "ar") {
//       language == changelanguage("ar");
//       themeData = Arabic;
//     } else if (check == "en") {
//       language = changelanguage("en");
//       themeData = English;
//     } else {
//       language = changelanguage(Get.deviceLocale!.languageCode);
//       themeData = English;
//     }
//     super.onInit();
//   }
// }
