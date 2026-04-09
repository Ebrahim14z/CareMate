import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class EditProfileController extends GetxController {
  final supabase = Supabase.instance.client;

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final dobController = TextEditingController();
  RxInt calculatedAge = 0.obs;
  RxInt age = 0.obs; // العمر الحالي من الداتا بيز
  RxString gender = "".obs;
  RxBool isLoading = false.obs;

  final formKey = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  Future<void> loadUserData() async {
    try {
      isLoading.value = true;

      final user = supabase.auth.currentUser;
      if (user == null) return;

      final data = await supabase
          .from('patients')
          .select()
          .eq('user_id', user.id)
          .maybeSingle();

      if (data != null) {
        nameController.text = data['full_name'] ?? "";
        phoneController.text = data['phone_number'] ?? "";
        age.value = data['age'] ?? 0;

        /// 👇 مهم جدًا
        calculatedAge.value = age.value;

        /// لو عايز تعرض العمر في التكست فيلد
        dobController.text = age.value.toString();
        gender.value = data['gender'] ?? "";
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to load profile");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> pickDate(BuildContext context) async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      dobController.text = pickedDate.toIso8601String().split("T").first;

      // حساب العمر
      calculatedAge!.value = calculateAge(pickedDate);
    }
  }

  // Future<void> saveProfile() async {
  //   if (!formKey.currentState!.validate()) return;

  //   try {
  //     isLoading.value = true;

  //     final user = supabase.auth.currentUser;
  //     if (user == null) return;

  //     await supabase
  //         .from('patients')
  //         .update({
  //           'full_name': nameController.text.trim(),
  //           'phone_number': phoneController.text.trim(),
  //           'age': dobController.text,
  //           'gender': gender.value,
  //         })
  //         .eq('user_id', user.id);

  //     Get.back();
  //     Get.snackbar("Success", "Profile updated successfully");
  //   } catch (e) {
  //     Get.snackbar("Error", "Update failed");
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }

  int calculateAge(DateTime birthDate) {
    final today = DateTime.now();
    int age = today.year - birthDate.year;

    if (today.month < birthDate.month ||
        (today.month == birthDate.month && today.day < birthDate.day)) {
      age--;
    }

    return age;
  }

  Future<void> saveProfile() async {
    if (!formKey.currentState!.validate()) return;

    try {
      isLoading.value = true;

      final user = supabase.auth.currentUser;
      if (user == null) return;

      /// 👇 خُد الرقم من الفيلد
      String phone = phoneController.text.trim();

      /// شيل أي مسافات
      phone = phone.replaceAll(" ", "");

      /// لو كاتب 01xxxxxxxxx
      if (phone.startsWith("0")) {
        phone = phone.substring(1);
      }

      /// لو مش كاتب +20
      if (!phone.startsWith("+20")) {
        phone = "+20$phone";
      }
      final response = await supabase
          .from('patients')
          .update({
            'full_name': nameController.text.trim(),
            'phone_number': phone,
            'age': calculatedAge!.value,
            'gender': gender.value,
          })
          .eq('user_id', user.id)
          .select();

      print("UPDATED: $response");

      if (response.isEmpty) {
        Get.snackbar("Error", "No profile found to update");
        return;
      }

      Get.back();
      Get.snackbar("Success", "Profile updated successfully");
    } catch (e) {
      print(e);
      Get.snackbar("Error", "Update failed");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    dobController.dispose();
    super.onClose();
  }
}
