// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;

// abstract class ResetPasswordController extends GetxController {
//   savePassword();
//   goToSuccess();
// }

// class ResetPasswordControllerImp extends ResetPasswordController {
//   // Controllers
//   late TextEditingController password;
//   late TextEditingController confirmPassword;

//   RxBool isLoading = false.obs;
//   RxBool hidePassword = true.obs;

//   // email OR phone
//   late String login;

//   @override
//   void onInit() {
//     super.onInit();

//     password = TextEditingController();
//     confirmPassword = TextEditingController();

//     final args = Get.arguments;
//     if (args == null || args["login"] == null) {
//       Get.snackbar("Error", "Missing reset data");
//       Get.back();
//       return;
//     }

//     login = args["login"];
//   }

//   @override
//   Future<void> savePassword() async {
//     if (password.text.isEmpty || confirmPassword.text.isEmpty) {
//       Get.snackbar("Error", "All fields are required");
//       return;
//     }

//     if (password.text.length < 6) {
//       Get.snackbar("Error", "Password must be at least 6 characters");
//       return;
//     }

//     if (password.text != confirmPassword.text) {
//       Get.snackbar("Error", "Passwords do not match");
//       return;
//     }

//     isLoading.value = true;

//     try {
//       final response = await http.post(
//         Uri.parse("http://10.0.2.2/caremate_api/api/reset_password.php"),
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({"login": login, "password": password.text.trim()}),
//       );

//       final data = jsonDecode(response.body);

//       if (data["status"] == "success") {
//         goToSuccess();
//       } else {
//         Get.snackbar("Error", data["message"]);
//       }
//     } catch (e) {
//       Get.snackbar("Error", "Server error, try again");
//     }

//     isLoading.value = false;
//   }

//   @override
//   goToSuccess() {
//     Get.offAllNamed("/succesresetpassword");
//   }

//   @override
//   void onClose() {
//     password.dispose();
//     confirmPassword.dispose();
//     super.onClose();
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class ResetPasswordController extends GetxController {
//   final supabase = Supabase.instance.client;

//   TextEditingController password = TextEditingController();
//   TextEditingController confirmPassword = TextEditingController();

//   RxBool isLoading = false.obs;

//   Future<void> savePassword() async {
//     if (password.text.isEmpty || confirmPassword.text.isEmpty) {
//       Get.snackbar("Error", "All fields required");
//       return;
//     }

//     if (password.text != confirmPassword.text) {
//       Get.snackbar("Error", "Passwords not match");
//       return;
//     }

//     try {
//       isLoading.value = true;

//       await supabase.auth.updateUser(
//         UserAttributes(password: password.text.trim()),
//       );

//       Get.snackbar("Success", "Password updated");

//       Get.offAllNamed("/login");
//     } catch (e) {
//       Get.snackbar("Error", e.toString());
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   @override
//   void onClose() {
//     password.dispose();
//     confirmPassword.dispose();
//     super.onClose();
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ResetPasswordController extends GetxController {
  final supabase = Supabase.instance.client;

  final password = TextEditingController();
  final confirmPassword = TextEditingController();

  RxBool isLoading = false.obs;

  Future<void> savePassword() async {
    final pass = password.text.trim();
    final confirm = confirmPassword.text.trim();

    if (pass.isEmpty || confirm.isEmpty) {
      Get.snackbar("Error", "All fields required");
      return;
    }

    if (pass.length < 6) {
      Get.snackbar("Error", "Password must be at least 6 characters");
      return;
    }

    if (pass != confirm) {
      Get.snackbar("Error", "Passwords do not match");
      return;
    }

    try {
      isLoading.value = true;

      final user = supabase.auth.currentUser;

      if (user == null) {
        Get.snackbar("Error", "Session expired, try again");
        Get.offAllNamed("/login");
        return;
      }

      await supabase.auth.updateUser(UserAttributes(password: pass));

      Get.snackbar("Success", "Password updated successfully");

      await supabase.auth.signOut();

      Get.offAllNamed("/login");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updatePassword(String newPassword) async {
    try {
      await supabase.auth.updateUser(UserAttributes(password: newPassword));

      // مهم جدًا 👇
      await supabase.auth.signOut();

      Get.offAllNamed("/login");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  @override
  void onClose() {
    password.dispose();
    confirmPassword.dispose();
    super.onClose();
  }
}
