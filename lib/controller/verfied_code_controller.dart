import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class VerifidCodeControllerImp extends GetxController {
  final supabase = Supabase.instance.client;
  RxBool isLoading = false.obs;
  RxInt secondsRemaining = 60.obs;
  RxBool canResend = false.obs;
  String normalizePhone(String phone) {
    phone = phone.trim().replaceAll(" ", "");

    if (phone.startsWith("01")) {
      return "+2$phone";
    }

    if (phone.startsWith("0020")) {
      return "+${phone.substring(2)}";
    }

    if (phone.startsWith("20") && !phone.startsWith("+")) {
      return "+$phone";
    }

    return phone;
  }

  Future<void> verifyOtp(String otp) async {
    try {
      isLoading.value = true;

      final data = Get.arguments;
      final email = data["email"].toString().trim();
      print("OTP Start");
      final res = await supabase.auth.verifyOTP(
        type: OtpType.signup,
        email: email,
        token: otp.trim(),
      );

      final user = res.user;

      if (user == null) {
        Get.snackbar("Error", "Invalid OTP");
        return;
      }

      final existing = await supabase
          .from("patients")
          .select()
          .eq("user_id", user.id)
          .maybeSingle();

      if (existing == null) {
        await supabase.from("patients").insert({
          "user_id": user.id,
          "full_name": data["full_name"],
          "phone_number": normalizePhone(data["phone"]),
          "gender": data["gender"],
          "age": data["age"] is int
              ? data["age"]
              : int.parse(data["age"].toString()), // ⭐ ده المهم
          "created_at": DateTime.now().toIso8601String(),
        });
      }
      Get.offAllNamed("/successsignup");
    } catch (e) {
      print(e); // عشان نشوف الخطأ الحقيقي
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void startTimer() {
    secondsRemaining.value = 60;
    canResend.value = false;

    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      secondsRemaining.value--;

      if (secondsRemaining.value <= 0) {
        canResend.value = true;
        return false;
      }
      return true;
    });
  }

  Future<void> resendOtp() async {
    try {
      final data = Get.arguments;
      final email = data["email"];

      await supabase.auth.signInWithOtp(email: email);

      Get.snackbar("Success", "OTP sent again");
      startTimer();
    } catch (e) {
      Get.snackbar("Error", "Failed to resend OTP");
    }
  }

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  goToResetPassword() {
    Get.offNamed("/resetpassword");
  }
}
