import 'package:caremate/controller/notification_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class LoginController extends GetxController {
  RxInt selected = 0.obs;
  final supabase = Supabase.instance.client;

  late TextEditingController emailOrPhone;
  late TextEditingController password;

  RxBool isShowPassword = true.obs;
  RxBool isLoading = false.obs;

  void selectTab(int index) {
    selected.value = index;
  }

  void togglePassword() {
    isShowPassword.value = !isShowPassword.value;
  }

  /// ✅ Login email
  Future<void> login() async {
    try {
      isLoading.value = true;

      final response = await supabase.auth.signInWithPassword(
        email: emailOrPhone.text.trim(),
        password: password.text.trim(),
      );

      if (response.user != null) {
        final user = response.user;

        final exist = await supabase
            .from('patients')
            .select()
            .eq('user_id', user!.id)
            .maybeSingle();

        if (exist == null && Get.arguments != null) {
          await supabase.from('patients').insert({
            "user_id": user.id,
            "full_name": Get.arguments["full_name"],
            "phone_number": Get.arguments["phone"],
            "gender": Get.arguments["gender"],
            "age": Get.arguments["age"],
          });
        }
        Get.put(NotificationController(), permanent: true);
        Get.offNamed("/homepage");
      }
    } on AuthException catch (e) {
      Get.snackbar("Login Failed", getErrorMessage(e.message));
    } finally {
      isLoading.value = false;
    }
  }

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

  Future<void> loginWithPhone() async {
    try {
      isLoading.value = true;
      final phone = normalizePhone(emailOrPhone.text.trim());
      // 1️⃣ نجيب user_id من جدول patients
      final patient = await supabase
          .from("patients")
          .select("user_id")
          .eq("phone_number", phone)
          .maybeSingle();

      if (patient == null) {
        Get.snackbar("Error", "Phone not registered");
        return;
      }

      final userId = patient["user_id"];

      // 2️⃣ نجيب الايميل من auth.users
      final userData = await supabase
          .from("users") // ⚠ لو عامل view على auth.users
          .select("email")
          .eq("id", userId)
          .maybeSingle();

      if (userData == null) {
        Get.snackbar("Error", "User not found");
        return;
      }

      final email = userData["email"];

      // 3️⃣ نعمل login بالايميل
      await supabase.auth.signInWithPassword(
        email: email,
        password: password.text.trim(),
      );

      Get.offAllNamed("/homepage");
    } on AuthException catch (e) {
      Get.snackbar("Login Failed", getErrorMessage(e.message));
    } finally {
      isLoading.value = false;
    }
  }

  String getErrorMessage(String message) {
    if (message.contains("Invalid login credentials")) {
      return "Email or password is incorrect";
    } else if (message.contains("Email not confirmed")) {
      return "Please verify your email first";
    } else if (message.contains("User not found")) {
      return "Account does not exist";
    } else if (message.contains("network")) {
      return "Check your internet connection";
    } else {
      return "Login failed. Try again";
    }
  }

  /// ✅ Google login
  Future<void> signInWithGoogle() async {
    try {
      await supabase.auth.signInWithOAuth(
        OAuthProvider.google,
        redirectTo: 'caremate://login-callback',
      );
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  void goTosignup() {
    Get.toNamed("/signup");
  }

  void goToForgotPassword() {
    Get.toNamed("/forgetpassword");
  }

  @override
  void onInit() {
    emailOrPhone = TextEditingController();
    password = TextEditingController();
    super.onInit();
  }

  @override
  void onClose() {
    emailOrPhone.dispose();
    password.dispose();
    super.onClose();
  }
}
