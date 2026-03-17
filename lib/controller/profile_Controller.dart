// import 'package:get/get.dart';

// class ProfileController extends GetxController {
//   RxString name = "Ebrahim Mohamed".obs;
//   RxString email = "ibrahimzenhom14@gmail.com".obs;
//   RxString imageUrl = "".obs;

//   RxString bloodType = "O+".obs;
//   RxString age = "23 Years".obs;
//   RxString gender = "Male".obs;
//   RxString chronicDisease = "None".obs;
//   RxString allergies = "Penicillin".obs;

//   RxBool isLoading = false.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     loadUserData();
//   }

//   void loadUserData() async {
//     try {
//       isLoading.value = true;

//       /// هنا بعدين هتجيب من Supabase
//       await Future.delayed(const Duration(milliseconds: 500));

//       /// مثال داتا
//       name.value = name.value;
//       email.value = email.value;
//       imageUrl.value = imageUrl.value;
//     } catch (e) {
//       Get.snackbar("Error", "Failed to load profile");
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   void updateProfile(String newName, String newEmail) {
//     if (newName.isEmpty || newEmail.isEmpty) {
//       Get.snackbar("Error", "Fields cannot be empty");
//       return;
//     }

//     if (!GetUtils.isEmail(newEmail)) {
//       Get.snackbar("Error", "Invalid Email");
//       return;
//     }

//     name.value = newName;
//     email.value = newEmail;

//     Get.snackbar("Success", "Profile Updated");
//   }

//   void updateMedicalInfo({
//     String? newBlood,
//     String? newAge,
//     String? newGender,
//     String? newChronic,
//     String? newAllergies,
//   }) {
//     if (newBlood != null) bloodType.value = newBlood;
//     if (newAge != null) age.value = newAge;
//     if (newGender != null) gender.value = newGender;
//     if (newChronic != null) chronicDisease.value = newChronic;
//     if (newAllergies != null) allergies.value = newAllergies;

//     Get.snackbar("Success", "Medical Info Updated");
//   }

//   void updateImage(String url) {
//     imageUrl.value = url;
//     Get.snackbar("Success", "Profile Image Updated");
//   }

//   void logout() {
//     /// بعدين Supabase.signOut()
//     Get.offAllNamed("/login");
//   }
// }

// import 'package:get/get.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class ProfileController extends GetxController {
//   final supabase = Supabase.instance.client;

//   RxString name = "".obs;
//   RxString email = "".obs;
//   RxString imageUrl = "".obs;

//   RxString bloodType = "".obs;
//   RxString age = "".obs;
//   RxString gender = "".obs;
//   RxString chronicDisease = "".obs;
//   RxString allergies = "".obs;

//   RxBool isLoading = false.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     loadUserData();
//   }

//   /// GET USER DATA FROM SUPABASE
//   Future<void> loadUserData() async {
//     try {
//       isLoading.value = true;

//       final user = supabase.auth.currentUser;

//       if (user == null) return;

//       final data = await supabase
//           .from('profiles')
//           .select()
//           .eq('id', user.id)
//           .single();

//       name.value = data['full_name'] ?? "";
//       email.value = data['email'] ?? "";
//       imageUrl.value = data['image_url'] ?? "";

//       bloodType.value = data['blood_type'] ?? "";
//       age.value = data['age'] ?? "";
//       gender.value = data['gender'] ?? "";
//       chronicDisease.value = data['chronic_disease'] ?? "";
//       allergies.value = data['allergies'] ?? "";
//     } catch (e) {
//       Get.snackbar("Error", "Failed to load profile");
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   /// UPDATE PROFILE
//   Future<void> updateProfile({
//     required String newName,
//     required String newEmail,
//   }) async {
//     if (newName.isEmpty || newEmail.isEmpty) {
//       Get.snackbar("Error", "Fields cannot be empty");
//       return;
//     }

//     if (!GetUtils.isEmail(newEmail)) {
//       Get.snackbar("Error", "Invalid Email");
//       return;
//     }

//     try {
//       final user = supabase.auth.currentUser;

//       if (user == null) return;

//       await supabase
//           .from('profiles')
//           .update({'name': newName, 'email': newEmail})
//           .eq('id', user.id);

//       name.value = newName;
//       email.value = newEmail;

//       Get.snackbar("Success", "Profile Updated");
//     } catch (e) {
//       Get.snackbar("Error", "Update Failed");
//     }
//   }

//   /// UPDATE MEDICAL INFO
//   Future<void> updateMedicalInfo({
//     String? newBlood,
//     String? newAge,
//     String? newGender,
//     String? newChronic,
//     String? newAllergies,
//   }) async {
//     try {
//       final user = supabase.auth.currentUser;

//       if (user == null) return;

//       await supabase
//           .from('profiles')
//           .update({
//             'blood_type': newBlood ?? bloodType.value,
//             'age': newAge ?? age.value,
//             'gender': newGender ?? gender.value,
//             'chronic_disease': newChronic ?? chronicDisease.value,
//             'allergies': newAllergies ?? allergies.value,
//           })
//           .eq('id', user.id);

//       if (newBlood != null) bloodType.value = newBlood;
//       if (newAge != null) age.value = newAge;
//       if (newGender != null) gender.value = newGender;
//       if (newChronic != null) chronicDisease.value = newChronic;
//       if (newAllergies != null) allergies.value = newAllergies;

//       Get.snackbar("Success", "Medical Info Updated");
//     } catch (e) {
//       Get.snackbar("Error", "Update Failed");
//     }
//   }

//   /// UPDATE PROFILE IMAGE
//   Future<void> updateImage(String url) async {
//     try {
//       final user = supabase.auth.currentUser;

//       if (user == null) return;

//       await supabase
//           .from('profiles')
//           .update({'image_url': url})
//           .eq('id', user.id);

//       imageUrl.value = url;

//       Get.snackbar("Success", "Profile Image Updated");
//     } catch (e) {
//       Get.snackbar("Error", "Image Update Failed");
//     }
//   }

//   /// LOGOUT
//   Future<void> logout() async {
//     await supabase.auth.signOut();

//     Get.offAllNamed("/login");
//   }
// }

import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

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

  // Future<void> loadUserData() async {
  //   try {
  //     isLoading.value = true;

  //     final user = supabase.auth.currentUser;

  //     if (user == null) {
  //       throw Exception("User not logged in");
  //     }

  //     final data = await supabase
  //         .from('patients')
  //         .select()
  //         .eq('user_id', user.id)
  //         .maybeSingle();

  //     if (data == null) {
  //       throw Exception("user not found");
  //     }

  //     name.value = data['full_name'] ?? "";
  //     phone.value = data['phone_number'] ?? "";
  //     age.value = data['age']?.toString() ?? "";
  //     gender.value = data['gender'] ?? "";
  //   } catch (e) {
  //     print(e);
  //     Get.snackbar("Error", e.toString());
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }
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

  Future<void> logout() async {
    await supabase.auth.signOut();
    Get.offAllNamed("/login");
  }
}
