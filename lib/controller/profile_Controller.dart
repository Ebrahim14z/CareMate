import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/material.dart';

class ProfileController extends GetxController {
  final supabase = Supabase.instance.client;
  RxString email = "".obs;
  RxString name = "".obs;
  RxString phone = "".obs;
  RxString age = "".obs;
  RxString gender = "".obs;
  RxBool notificationsEnabled = true.obs;
  RxBool darkMode = false.obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  Future<void> loadUserData() async {
    try {
      isLoading.value = true;

      final user = supabase.auth.currentUser;

      if (user == null) {
        throw Exception("User not logged in");
      }

      /// email من auth
      email.value = user.email ?? "";

      final data = await supabase
          .from('patients')
          .select()
          .eq('user_id', user.id)
          .maybeSingle();

      if (data == null) {
        throw Exception("Profile not found");
      }

      name.value = data['full_name'] ?? "";
      phone.value = data['phone_number'] ?? "";
      age.value = data['age']?.toString() ?? "";
      gender.value = data['gender'] ?? "";
    } catch (e) {
      print(e);
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateProfile({
    required String newName,
    required String newPhone,
  }) async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) return;

      await supabase
          .from('patients')
          .update({'full_name': newName, 'phone_number': newPhone})
          .eq('id', user.id);

      name.value = newName;
      phone.value = newPhone;

      Get.snackbar("Success", "Profile Updated");
    } catch (e) {
      Get.snackbar("Error", "Update Failed");
    }
  }

  Future<void> updateMedicalInfo({String? newAge, String? newGender}) async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) return;

      await supabase
          .from('patients')
          .update({
            'age': newAge ?? age.value,
            'gender': newGender ?? gender.value,
          })
          .eq('id', user.id);

      if (newAge != null) age.value = newAge;
      if (newGender != null) gender.value = newGender;

      Get.snackbar("Success", "Updated");
    } catch (e) {
      Get.snackbar("Error", "Update Failed");
    }
  }

  void goToeditprofile() {
    Get.toNamed("/edit_profile");
  }

  Future<void> logout() async {
    await supabase.auth.signOut();
    Get.offAllNamed("/login");
  }
}
