// import 'package:get/get.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';
// import 'package:flutter/material.dart';
// import 'dart:io';
// import 'package:image_pickers/image_pickers.dart';
// class ProfileController extends GetxController {
//   final supabase = Supabase.instance.client;
//   RxString email = "".obs;
//   RxString name = "".obs;
//   RxString phone = "".obs;
//   RxString age = "".obs;
//   RxString gender = "".obs;
//   RxBool notificationsEnabled = true.obs;
//   RxBool darkMode = false.obs;
//   RxBool isLoading = false.obs;
// RxString profileImage = "".obs;
// final ImagePicker _picker = ImagePicker();
//   @override
//   void onInit() {
//     super.onInit();
//     loadUserData();
//   }

//   Future<void> loadUserData() async {
//     try {
//       isLoading.value = true;

//       final user = supabase.auth.currentUser;

//       if (user == null) {
//         throw Exception("User not logged in");
//       }

//       /// email من auth
//       email.value = user.email ?? "";

//       final data = await supabase
//           .from('patients')
//           .select()
//           .eq('user_id', user.id)
//           .maybeSingle();

//       if (data == null) {
//         throw Exception("Profile not found");
//       }

//       name.value = data['full_name'] ?? "";
//       phone.value = data['phone_number'] ?? "";
//       age.value = data['age']?.toString() ?? "";
//       gender.value = data['gender'] ?? "";
//     } catch (e) {
//       print(e);
//       Get.snackbar("Error", e.toString());
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   Future<void> updateProfile({
//     required String newName,
//     required String newPhone,
//   }) async {
//     try {
//       final user = supabase.auth.currentUser;
//       if (user == null) return;

//       await supabase
//           .from('patients')
//           .update({'full_name': newName, 'phone_number': newPhone})
//           .eq('id', user.id);

//       name.value = newName;
//       phone.value = newPhone;

//       Get.snackbar("Success", "Profile Updated");
//     } catch (e) {
//       Get.snackbar("Error", "Update Failed");
//     }
//   }

//   Future<void> updateMedicalInfo({String? newAge, String? newGender}) async {
//     try {
//       final user = supabase.auth.currentUser;
//       if (user == null) return;

//       await supabase
//           .from('patients')
//           .update({
//             'age': newAge ?? age.value,
//             'gender': newGender ?? gender.value,
//           })
//           .eq('id', user.id);

//       if (newAge != null) age.value = newAge;
//       if (newGender != null) gender.value = newGender;

//       Get.snackbar("Success", "Updated");
//     } catch (e) {
//       Get.snackbar("Error", "Update Failed");
//     }
//   }

//   void goToeditprofile() {
//     Get.toNamed("/edit_profile");
//   }

//   Future<void> logout() async {
//     await supabase.auth.signOut();
//     Get.offAllNamed("/login");
//   }
// }

// Future<void> pickAndUploadImage() async {
//   try {
//     final source = await Get.dialog<ImageSource>(
//       AlertDialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//         title: const Text(
//           "Choose Image Source",
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             ListTile(
//               leading: const Icon(Icons.camera_alt, color: Color(0xff2563EB)),
//               title: const Text("Camera"),
//               onTap: () => Get.back(result: ImageSource.camera),
//             ),
//             ListTile(
//               leading: const Icon(Icons.photo_library, color: Color(0xff2563EB)),
//               title: const Text("Gallery"),
//               onTap: () => Get.back(result: ImageSource.gallery),
//             ),
//           ],
//         ),
//       ),
//     );

//     if (source == null) return;

//     isLoading.value = true;

//     final XFile? image = await _picker.pickImage(
//       source: source,
//       imageQuality: 80,
//     );

//     if (image == null) return;

//     final user = supabase.auth.currentUser;
//     if (user == null) return;

//     final file = File(image.path);
//     final fileName = "profile_${user.id}_${DateTime.now().millisecondsSinceEpoch}.jpg";

//     // رفع الصورة على Supabase Storage
//     await supabase.storage
//         .from('profiles')
//         .upload(fileName, file, fileOptions: const FileOptions(upsert: true));

//     // جيب الـ public URL
//     final imageUrl = supabase.storage
//         .from('profiles')
//         .getPublicUrl(fileName);

//     // حدّث في جدول patients
//     await supabase
//         .from('patients')
//         .update({'profile_picture': imageUrl})
//         .eq('user_id', user.id);

//     profileImage.value = imageUrl;

//     Get.snackbar(
//       "Success",
//       "Profile picture updated",
//       backgroundColor: const Color(0xffEEFDF4),
//       colorText: const Color(0xff22C55E),
//     );
//   } catch (e) {
//     print("Error uploading image: $e");
//     Get.snackbar("Error", "Failed to upload image");
//   } finally {
//     isLoading.value = false;
//   }
// }

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/material.dart';
import 'dart:io';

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
  RxString profileImage = "".obs;
  final ImagePicker _picker = ImagePicker();

  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  Future<void> loadUserData() async {
    try {
      isLoading.value = true;

      final user = supabase.auth.currentUser;
      if (user == null) throw Exception("User not logged in");

      email.value = user.email ?? "";

      final data = await supabase
          .from('patients')
          .select()
          .eq('user_id', user.id)
          .maybeSingle();

      if (data == null) throw Exception("Profile not found");

      name.value = data['full_name'] ?? "";
      phone.value = data['phone_number'] ?? "";
      age.value = data['age']?.toString() ?? "";
      gender.value = data['gender'] ?? "";
      profileImage.value = data['profile_picture'] ?? ""; // ← أضيف دي
    } catch (e) {
      print(e);
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> pickAndUploadImage() async {
    try {
      // Dialog لاختيار المصدر
      final source = await Get.dialog<ImageSource>(
        AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            "Choose Image Source",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt, color: Color(0xff2563EB)),
                title: const Text("Camera"),
                onTap: () => Get.back(result: ImageSource.camera),
              ),
              ListTile(
                leading: const Icon(
                  Icons.photo_library,
                  color: Color(0xff2563EB),
                ),
                title: const Text("Gallery"),
                onTap: () => Get.back(result: ImageSource.gallery),
              ),
            ],
          ),
        ),
      );

      if (source == null) return;

      isLoading.value = true;

      final XFile? image = await _picker.pickImage(
        source: source,
        imageQuality: 80,
      );

      if (image == null) return;

      final user = supabase.auth.currentUser;
      if (user == null) return;

      final file = File(image.path);
      final fileName =
          "profile_${user.id}_${DateTime.now().millisecondsSinceEpoch}.jpg";

      // رفع الصورة على Supabase Storage
      await supabase.storage
          .from('profiles')
          .upload(fileName, file, fileOptions: const FileOptions(upsert: true));

      // جيب الـ public URL
      final imageUrl = supabase.storage.from('profiles').getPublicUrl(fileName);

      // حدّث في جدول patients
      await supabase
          .from('patients')
          .update({'profile_picture': imageUrl})
          .eq('user_id', user.id);

      profileImage.value = imageUrl;

      Get.snackbar(
        "Success",
        "Profile picture updated",
        backgroundColor: const Color(0xffEEFDF4),
        colorText: const Color(0xff22C55E),
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      print("Error uploading image: $e");
      Get.snackbar("Error", "Failed to upload image");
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
          .eq('user_id', user.id);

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
          .eq('user_id', user.id);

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
