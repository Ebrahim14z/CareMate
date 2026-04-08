import 'package:caremate/data/model/medicine_model.dart';
import 'package:caremate/view/screen/auth/login_page.dart';
import 'package:caremate/view/screen/auth/signup/signup_page.dart';
import 'package:caremate/view/screen/diagonsisScreen.dart';
import 'package:caremate/view/screen/find_doctor.dart';
import 'package:caremate/view/screen/home.dart';
import 'package:caremate/view/screen/profile/profile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeController extends GetxController {
  RxString username = "Ebrahim".obs;
  final supabase = Supabase.instance.client;
  var searchText = "".obs;

  final nextMedicine = Rxn<Map<String, dynamic>>();
  final isLoading = false.obs;
  final List<Widget> pages = [const SizedBox(), FindDoctorPage(), Profile()];
  RxInt currentIndex = 0.obs;

  void changePage(int index) async {
    currentIndex.value = index;

    if (index == 1) {
      await Get.toNamed("/profile");
      currentIndex.value = 0;
    }
  }

  void updateSearch(String value) {
    searchText.value = value;
  }

  void goToLabTest() {
    Get.toNamed("/lab_test");
  }

  void goToXray() {
    Get.toNamed("/X_rayPage");
  }

  void goToSymptom_check() {
    Get.toNamed("/Steponeselectarea");
  }

  void goToReminder() {
    Get.toNamed("/MedicineReminderPage");
  }

  void goToChat() {
    Get.toNamed("/chatbot");
  }

  void goToProfile() {
    Get.toNamed("/profile");
  }

  void goToFind_doctor() {
    Get.toNamed("/FindDoctorPage");
  }

  void goToDiagnosis() {
    Get.to(() => DiagnosisScreen());
  }

  @override
  void onInit() {
    getUserName();
    fetchNextMedicine();

    super.onInit();
  }

  // Future<void> fetchNextMedicine() async {
  //   try {
  //     isLoading.value = true;

  //     final userId = Supabase.instance.client.auth.currentUser?.id;
  //     if (userId == null) return;

  //     // جيب كل الأدوية بتاعت اليوزر
  //     final response = await Supabase.instance.client
  //         .from('pills')
  //         .select('name, time')
  //         .eq('user_id', userId);

  //     final now = TimeOfDay.now();
  //     final nowMinutes = now.hour * 60 + now.minute;

  //     Map<String, dynamic>? closest;
  //     int minDiff = 9999;

  //     for (final pill in response) {
  //       // time مخزنة كـ String مثلاً "08:00 AM" أو "HH:mm"
  //       final timeParts = (pill["time"] as String).split(":");
  //       final hour = int.tryParse(timeParts[0]) ?? 0;
  //       final minute = int.tryParse(timeParts[1]?.split(" ")[0] ?? "0") ?? 0;
  //       final pillMinutes = hour * 60 + minute;

  //       final diff = pillMinutes - nowMinutes;

  //       // الأقرب بعد دلوقتي
  //       if (diff >= 0 && diff < minDiff) {
  //         minDiff = diff;
  //         closest = pill;
  //       }
  //     }

  //     // لو مفيش دواء بعد دلوقتي، خد أول دواء بكره
  //     if (closest == null && response.isNotEmpty) {
  //       closest = response[0];
  //     }

  //     nextMedicine.value = closest;
  //   } catch (e) {
  //     print("Error: $e");
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }
  // Future<void> fetchNextMedicine() async {
  //   try {
  //     isLoading.value = true;

  //     final userId = Supabase.instance.client.auth.currentUser?.id;
  //     if (userId == null) return;

  //     final response = await Supabase.instance.client
  //         .from('pills')
  //         .select('name, time')
  //         .eq('user_id', userId);

  //     final now = TimeOfDay.now();
  //     final nowMinutes = now.hour * 60 + now.minute;

  //     Map<String, dynamic>? closest;
  //     int minDiff = 9999;

  //     for (final pill in response) {
  //       // "HH:mm:ss" format
  //       final parts = (pill["time"] as String).split(":");
  //       final hour = int.tryParse(parts[0]) ?? 0;
  //       final minute = int.tryParse(parts[1]) ?? 0;
  //       final pillMinutes = hour * 60 + minute;

  //       final diff = pillMinutes - nowMinutes;

  //       if (diff >= 0 && diff < minDiff) {
  //         minDiff = diff;
  //         closest = {
  //           "name": pill["name"],
  //           // بنحوله لـ "08:00 AM" عشان يتعرض حلو
  //           "time": _formatTime(hour, minute),
  //         };
  //       }
  //     }

  //     // لو مفيش دواء بعد دلوقتي خد أول دواء
  //     if (closest == null && response.isNotEmpty) {
  //       final parts = (response[0]["time"] as String).split(":");
  //       final hour = int.tryParse(parts[0]) ?? 0;
  //       final minute = int.tryParse(parts[1]) ?? 0;
  //       closest = {
  //         "name": response[0]["name"],
  //         "time": _formatTime(hour, minute),
  //       };
  //     }

  //     nextMedicine.value = closest;
  //   } catch (e) {
  //     print("Error: $e");
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }
  Future<void> fetchNextMedicine() async {
    try {
      isLoading.value = true;

      final userId = Supabase.instance.client.auth.currentUser?.id;
      print("=== USER ID: $userId ===");

      if (userId == null) {
        print("=== NO USER ===");
        return;
      }

      final response = await Supabase.instance.client
          .from('pills')
          .select('name, time')
          .eq('user_id', userId); // ← هنا كان غلط كنت حاطط 'id' بدل 'user_id'

      print("=== RESPONSE: $response ===");

      final now = TimeOfDay.now();
      final nowMinutes = now.hour * 60 + now.minute;

      Map<String, dynamic>? closest;
      int minDiff = 9999;

      for (final pill in response) {
        final parts = (pill["time"] as String).split(":");
        final hour = int.tryParse(parts[0]) ?? 0;
        final minute = int.tryParse(parts[1]) ?? 0;
        final pillMinutes = hour * 60 + minute;
        final diff = pillMinutes - nowMinutes;

        if (diff >= 0 && diff < minDiff) {
          minDiff = diff;
          closest = {"name": pill["name"], "time": _formatTime(hour, minute)};
        }
      }

      if (closest == null && response.isNotEmpty) {
        final parts = (response[0]["time"] as String).split(":");
        final hour = int.tryParse(parts[0]) ?? 0;
        final minute = int.tryParse(parts[1]) ?? 0;
        closest = {
          "name": response[0]["name"],
          "time": _formatTime(hour, minute),
        };
      }

      nextMedicine.value = closest;
    } catch (e) {
      print("=== ERROR: $e ===");
    } finally {
      isLoading.value = false;
    }
  }

  String _formatTime(int hour, int minute) {
    final period = hour >= 12 ? "PM" : "AM";
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    final displayMinute = minute.toString().padLeft(2, '0');
    return "$displayHour:$displayMinute $period";
  }

  Future<void> getUserName() async {
    try {
      final user = supabase.auth.currentUser;

      if (user == null) return;

      final data = await supabase
          .from("patients")
          .select("full_name")
          .eq("user_id", user.id)
          .maybeSingle();

      if (data != null && data["full_name"] != null) {
        username.value = data["full_name"];
      }
    } catch (e) {
      print("Supabase error: $e");
    }
  }
}
