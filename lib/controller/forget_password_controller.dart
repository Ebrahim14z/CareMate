// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;

// class ForgetPasswordController extends GetxController {
//   // true = Email | false = Phone
//   RxBool useEmail = true.obs;

//   TextEditingController contact = TextEditingController();
//   RxBool isLoading = false.obs;

//   void selectEmail() => useEmail.value = true;
//   void selectPhone() => useEmail.value = false;

//   Future<void> sendCode() async {
//     // ✅ validation
//     if (contact.text.trim().isEmpty) {
//       Get.snackbar(
//         "Error",
//         "Please enter your ${useEmail.value ? 'email' : 'phone'}",
//         snackPosition: SnackPosition.BOTTOM,
//       );
//       return;
//     }

//     isLoading.value = true;

//     try {
//       final response = await http.post(
//         Uri.parse("http://10.0.2.2/caremate_api/api/forgot_password.php"),
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({"login": contact.text.trim()}),
//       );

//       // ✅ مهم جدًا
//       if (response.statusCode != 200) {
//         throw Exception("Server Error");
//       }

//       final data = jsonDecode(response.body);

//       if (data["status"] == "success") {
//         Get.offNamed(
//           "/verifiedcode",
//           arguments: {"login": contact.text.trim()},
//         );
//       } else {
//         Get.snackbar(
//           "Error",
//           data["message"] ?? "Something went wrong",
//           snackPosition: SnackPosition.BOTTOM,
//         );
//       }
//     } catch (e) {
//       Get.snackbar(
//         "Error",
//         e.toString(), // 👈 عايزين نشوف الخطأ الحقيقي
//         snackPosition: SnackPosition.BOTTOM,
//       );
//     } finally {
//       // ✅ كده مستحيل يفضل loading
//       isLoading.value = false;
//     }
//   }

//   @override
//   void onClose() {
//     contact.dispose();
//     super.onClose();
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ForgetPasswordController extends GetxController {
  final supabase = Supabase.instance.client;

  TextEditingController email = TextEditingController();
  RxBool isLoading = false.obs;

  Future<void> sendResetLink() async {
    if (email.text.trim().isEmpty) {
      Get.snackbar("Error", "Enter your email");
      return;
    }

    try {
      isLoading.value = true;

      await supabase.auth.resetPasswordForEmail(
        email.text.trim(),
        redirectTo: "caremate://reset-password",
      );

      Get.snackbar("Success", "Reset link sent to your email");

      Get.back(); // يرجع للوجين
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    email.dispose();
    super.onClose();
  }
}
