import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class VerifyResetOtpController extends GetxController {
  final supabase = Supabase.instance.client;

  final otpController = TextEditingController();
  RxBool isLoading = false.obs;

  // Future<void> verifyOtp() async {
  //   final email = Get.arguments["email"];
  //   final otp = otpController.text.trim();

  //   if (otp.isEmpty) {
  //     Get.snackbar("Error", "Enter OTP");
  //     return;
  //   }

  //   try {
  //     isLoading.value = true;

  //     final res = await supabase.auth.verifyOTP(
  //       type: OtpType.email,
  //       email: email,
  //       token: otp,
  //     );

  //     if (res.session == null) {
  //       Get.snackbar("Error", "Invalid OTP");
  //       return;
  //     }

  //     Get.toNamed("/new-password");
  //   } catch (e) {
  //     Get.snackbar("Error", e.toString());
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }
  // Future<void> verifyOtp(String otp) async {
  //   final email = Get.arguments;

  //   try {
  //     isLoading.value = true;

  //     final res = await supabase.auth.verifyOTP(
  //       type: OtpType.recovery,
  //       email: email,
  //       token: otp,
  //     );

  //     if (res.user != null) {
  //       Get.offAllNamed("/resetpassword");
  //     } else {
  //       Get.snackbar("Error", "Invalid OTP");
  //     }
  //   } catch (e) {
  //     Get.snackbar("Error", e.toString());
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }
  Future<void> verifyOtp(String otp) async {
    final email = Get.arguments;

    if (otp.isEmpty) {
      Get.snackbar("Error", "Enter OTP");
      return;
    }

    try {
      isLoading.value = true;

      final res = await supabase.auth.verifyOTP(
        type: OtpType.recovery, // مهم جدًا
        email: email,
        token: otp,
      );

      if (res.session != null) {
        Get.offAllNamed("/resetpassword");
      } else {
        Get.snackbar("Error", "Invalid OTP");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    otpController.dispose();
    super.onClose();
  }
}
