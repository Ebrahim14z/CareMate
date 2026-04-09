// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class ForgetPasswordController extends GetxController {
//   final supabase = Supabase.instance.client;

//   TextEditingController email = TextEditingController();
//   RxBool isLoading = false.obs;

//   Future<void> sendResetLink() async {
//     if (email.text.trim().isEmpty) {
//       Get.snackbar("Error", "Enter your email");
//       return;
//     }

//     try {
//       isLoading.value = true;

//       await supabase.auth.resetPasswordForEmail(
//         email.text.trim(),
//         redirectTo: "caremate://reset-password",
//       );

//       Get.snackbar("Success", "Reset link sent to your email");

//       Get.back(); // يرجع للوجين
//     } catch (e) {
//       Get.snackbar("Error", e.toString());
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   @override
//   void onClose() {
//     email.dispose();
//     super.onClose();
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ForgetPasswordController extends GetxController {
  final supabase = Supabase.instance.client;

  final emailController = TextEditingController();
  RxBool isLoading = false.obs;

  // Future<void> sendOtp() async {
  //   final email = emailController.text.trim();

  //   if (email.isEmpty) {
  //     Get.snackbar("Error", "Enter your email");
  //     return;
  //   }

  //   try {
  //     isLoading.value = true;

  //     await supabase.auth.signInWithOtp(email: email);

  //     Get.toNamed("/verify-reset-otp", arguments: {"email": email});

  //     Get.snackbar("Success", "OTP sent to your email");
  //   } catch (e) {
  //     Get.snackbar("Error", e.toString());
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }
  // Future<void> sendOtp() async {
  //   final email = emailController.text.trim();

  //   if (email.isEmpty) {
  //     Get.snackbar("Error", "Enter your email");
  //     return;
  //   }

  //   try {
  //     isLoading.value = true;

  //     await supabase.auth.resetPasswordForEmail(
  //       email,
  //       redirectTo: "caremate://reset-password",
  //     );

  //     Get.snackbar("Success", "Reset link sent to your email");

  //     Get.toNamed("/verify-reset-otp", arguments: {"email": email});
  //   } catch (e) {
  //     Get.snackbar("Error", e.toString());
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }
  // Future<void> sendOtp() async {
  //   final email = emailController.text.trim();

  //   if (email.isEmpty) {
  //     Get.snackbar("Error", "Enter your email");
  //     return;
  //   }

  //   try {
  //     isLoading.value = true;

  //     await supabase.auth.signInWithOtp(
  //       email: email,
  //       shouldCreateUser: false, // مهم 🔥
  //     );

  //     Get.toNamed("/verify-reset-otp", arguments: email);

  //     Get.snackbar("Success", "OTP sent to your email");
  //   } catch (e) {
  //     Get.snackbar("Error", e.toString());
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }
  // Future<void> sendOtp() async {
  //   final email = emailController.text.trim();

  //   if (email.isEmpty) {
  //     Get.snackbar("Error", "Enter your email");
  //     return;
  //   }

  //   try {
  //     isLoading.value = true;

  //     await supabase.auth.resetPasswordForEmail(email);

  //     Get.toNamed("/verify-reset-otp", arguments: email);

  //     Get.snackbar("Success", "OTP sent to your email");
  //   } catch (e) {
  //     Get.snackbar("Error", e.toString());
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }
  // Future<void> sendOtp() async {
  //   final email = emailController.text.trim();

  //   if (email.isEmpty) {
  //     Get.snackbar("Error", "Enter your email");
  //     return;
  //   }

  //   try {
  //     isLoading.value = true;

  //     await supabase.auth.resetPasswordForEmail(email);

  //     // مهم 👇
  //     Get.offNamed("/verifiedcode", arguments: email);
  //   } catch (e) {
  //     Get.snackbar("Error", e.toString());
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }
  Future<void> sendOtp() async {
    final email = emailController.text.trim();

    if (email.isEmpty) {
      Get.snackbar("Error", "Enter your email");
      return;
    }

    try {
      isLoading.value = true;

      await supabase.auth.signInWithOtp(
        email: email,
        shouldCreateUser: false,
        emailRedirectTo: null, // مهم 🔥
      );

      Get.toNamed("/verifiedcode", arguments: email);

      Get.snackbar("Success", "OTP sent to your email");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void goToVerfyotp() {
    Get.toNamed("/verifiedcode");
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
