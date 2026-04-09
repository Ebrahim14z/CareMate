import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ChangePasswordController extends GetxController {
  final supabase = Supabase.instance.client;

  /// Controllers

  RxBool isLoading = false.obs;
  RxBool obscureCurrent = true.obs;
  RxBool obscureNew = true.obs;
  RxBool obscureConfirm = true.obs;

  /// Password Strength
  RxString passwordStrength = "Weak".obs;

  // ==============================
  // 🔎 Password Strength Checker
  // ==============================
  void checkPasswordStrength(String password) {
    if (password.length < 6) {
      passwordStrength.value = "Weak";
    } else if (password.length < 8) {
      passwordStrength.value = "Medium";
    } else if (RegExp(
      r'^(?=.*[A-Z])(?=.*[0-9])(?=.*[!@#\$&*~]).+$',
    ).hasMatch(password)) {
      passwordStrength.value = "Strong";
    } else {
      passwordStrength.value = "Medium";
    }
  }

  // ==============================
  // 🔐 Change Password Logic
  // ==============================

  Future<void> changePassword({
    required String currentPass,
    required String newPass,
  }) async {
    try {
      isLoading.value = true;

      final user = supabase.auth.currentUser;
      if (user == null) {
        throw Exception("User not logged in");
      }

      if (newPass.length < 6) {
        Get.snackbar("Error", "Password must be at least 6 characters");
        return;
      }

      /// Re-auth
      await supabase.auth.signInWithPassword(
        email: user.email!,
        password: currentPass,
      );

      /// Update
      await supabase.auth.updateUser(UserAttributes(password: newPass));

      await supabase.auth.signOut();

      Get.offAllNamed("/login");

      Get.snackbar(
        "Success",
        "Password changed successfully. Please login again.",
      );
    } on AuthException catch (e) {
      Get.snackbar("Error", e.message);
    } catch (e) {
      Get.snackbar("Error", "Something went wrong");
    } finally {
      isLoading.value = false;
    }
  }
}
