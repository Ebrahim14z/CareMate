import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SignUpController extends GetxController {
  final supabase = Supabase.instance.client;

  // Controllers
  TextEditingController fullName = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();

  RxString gender = "".obs;
  RxBool isLoading = false.obs;

  // Date + Age
  Rx<DateTime?> selectedDate = Rx<DateTime?>(null);
  RxInt age = 0.obs;

  void pickDate(DateTime date) {
    selectedDate.value = date;
    age.value = calculateAge(date);
  }

  int calculateAge(DateTime birthDate) {
    final today = DateTime.now();
    int age = today.year - birthDate.year;

    if (today.month < birthDate.month ||
        (today.month == birthDate.month && today.day < birthDate.day)) {
      age--;
    }
    return age;
  }

  goTologin() {
    Get.toNamed("/login");
  }

  String get ageCategory {
    if (age.value < 12) return "Child";
    if (age.value < 60) return "Adult";
    return "Senior";
  }

  // Future<void> signUp() async {
  //   if (fullName.text.isEmpty ||
  //       email.text.isEmpty ||
  //       phone.text.isEmpty ||
  //       password.text.isEmpty ||
  //       confirmPassword.text.isEmpty) {
  //     Get.snackbar("Error", "All fields required");
  //     return;
  //   }

  //   if (password.text != confirmPassword.text) {
  //     Get.snackbar("Error", "Passwords not match");
  //     return;
  //   }

  //   if (!isStrongPassword(password.text)) {
  //     Get.snackbar(
  //       "Weak Password",
  //       "Password must contain uppercase, lowercase, number and special character",
  //     );
  //     return;
  //   }

  //   try {
  //     isLoading.value = true;

  //     await supabase.auth.signUp(
  //       email: email.text.trim(),
  //       password: password.text.trim(),
  //       emailRedirectTo: "caremate://login-callback",
  //       data: {
  //         "full_name": fullName.text.trim(),
  //         "phone": phone.text.trim(),
  //         "gender": gender.value,
  //         "age": age.value,
  //       },
  //     );

  //     Get.snackbar(
  //       "Success",
  //       "Verification link sent to your email",
  //       snackPosition: SnackPosition.BOTTOM,
  //     );

  //     Get.offNamed("/login");
  //   } catch (e) {
  //     Get.snackbar("Error", e.toString());
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }
  Future<void> signUp() async {
    if (fullName.text.isEmpty ||
        email.text.isEmpty ||
        phone.text.isEmpty ||
        password.text.isEmpty ||
        confirmPassword.text.isEmpty ||
        selectedDate.value == null) {
      Get.snackbar("Error", "All fields required");
      return;
    }

    if (password.text != confirmPassword.text) {
      Get.snackbar("Error", "Passwords not match");
      return;
    }

    if (!isStrongPassword(password.text)) {
      Get.snackbar(
        "Weak Password",
        "Password must contain uppercase, lowercase, number and special character",
      );
      return;
    }

    try {
      isLoading.value = true;

      // ⭐ إرسال OTP
      final res = await supabase.auth.signUp(
        email: email.text.trim(),
        password: password.text.trim(),
        data: {'role': 'patient'},
      );
      final birthDate = selectedDate.value!;
      int age = DateTime.now().year - birthDate.year;

      if (DateTime.now().month < birthDate.month ||
          (DateTime.now().month == birthDate.month &&
              DateTime.now().day < birthDate.day)) {
        age--;
      }
      print("AGE SENT TO DB: $age");
      // ⭐ نمرر البيانات لصفحة OTP
      Get.toNamed(
        "/verifiedcodesignp",
        arguments: {
          "email": email.text.trim(),
          "full_name": fullName.text.trim(),
          "phone": phone.text.trim(),
          "gender": gender.value,
          "age": age,
          "password": password.text.trim(),
        },
      );
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  bool isStrongPassword(String password) {
    final regex = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&]).{8,}$',
    );
    return regex.hasMatch(password);
  }
}
