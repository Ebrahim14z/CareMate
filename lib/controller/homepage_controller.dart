import 'package:caremate/data/model/medicine_model.dart';
import 'package:caremate/view/screen/auth/login_page.dart';
import 'package:caremate/view/screen/auth/signup/signup_page.dart';
import 'package:caremate/view/screen/diagonsisScreen.dart';
import 'package:caremate/view/screen/find_doctor.dart';
import 'package:caremate/view/screen/follow_ups_page.dart';
import 'package:caremate/view/screen/home.dart';
import 'package:caremate/view/screen/myappointmentspage.dart';
import 'package:caremate/view/screen/profile/profile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:geolocator/geolocator.dart';
import 'package:share_plus/share_plus.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  RxString username = "".obs;
  final supabase = Supabase.instance.client;
  var searchText = "".obs;
  final nextAppointment = Rxn<Map<String, dynamic>>();
  final nextMedicine = Rxn<Map<String, dynamic>>();
  final isLoading = false.obs;
  final List<Widget> pages = [
    const SizedBox(),
    FindDoctorPage(),
    Profile(),
    FollowUpsPage(),
    MyAppointmentsPage(),
  ];
  RxInt currentIndex = 0.obs;

  void changePage(int index) async {
    currentIndex.value = index;

    if (index == 1) {
      await Get.toNamed("/profile");
      currentIndex.value = 0;
    }
    if (index == 2) {
      await Get.toNamed("/follow-up");
      currentIndex.value = 0;
    }
    if (index == 3) {
      await Get.toNamed("/follow-appoinment");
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
    fetchNextAppointment();
    super.onInit();
  }

  // Future<void> fetchNextMedicine() async {
  //   try {
  //     isLoading.value = true;

  //     final userId = Supabase.instance.client.auth.currentUser?.id;
  //     print("=== USER ID: $userId ===");

  //     if (userId == null) {
  //       print("=== NO USER ===");
  //       return;
  //     }

  //     final response = await Supabase.instance.client
  //         .from('pills')
  //         .select('name, time')
  //         .eq('user_id', userId); // ← هنا كان غلط كنت حاطط 'id' بدل 'user_id'

  //     print("=== RESPONSE: $response ===");

  //     final now = TimeOfDay.now();
  //     final nowMinutes = now.hour * 60 + now.minute;

  //     Map<String, dynamic>? closest;
  //     int minDiff = 9999;

  //     for (final pill in response) {
  //       final parts = (pill["time"] as String).split(":");
  //       final hour = int.tryParse(parts[0]) ?? 0;
  //       final minute = int.tryParse(parts[1]) ?? 0;
  //       final pillMinutes = hour * 60 + minute;
  //       final diff = pillMinutes - nowMinutes;

  //       if (diff >= 0 && diff < minDiff) {
  //         minDiff = diff;
  //         closest = {"name": pill["name"], "time": _formatTime(hour, minute)};
  //       }
  //     }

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
  //     print("=== ERROR: $e ===");
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }
  Future<void> fetchNextMedicine() async {
    try {
      isLoading.value = true;

      final userId = Supabase.instance.client.auth.currentUser?.id;
      if (userId == null) return;

      final response = await Supabase.instance.client
          .from('pills')
          .select('name, time')
          .eq('user_id', userId);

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

        // بس الأدوية اللي لسه معادها ما جاش
        if (diff >= 0 && diff < minDiff) {
          minDiff = diff;
          closest = {"name": pill["name"], "time": _formatTime(hour, minute)};
        }
      }

      // لو مفيش دواء بعد دلوقتي → null → هيظهر No Medicine
      nextMedicine.value = closest;
    } catch (e) {
      print("Error: $e");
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

  Future<void> callEmergency() async {
    Get.defaultDialog(
      title: "Emergency Call",
      middleText: "Are you sure you want to call 123?",
      textConfirm: "Call",
      textCancel: "Cancel",
      confirmTextColor: Get.theme.colorScheme.onPrimary,
      onConfirm: () async {
        Get.back();

        final Uri phoneUri = Uri.parse("tel:123");

        if (await canLaunchUrl(phoneUri)) {
          await launchUrl(phoneUri);
        } else {
          Get.snackbar("Error", "Cannot make phone call");
        }
      },
    );
  }

  Future<void> callEmergency2() async {
    final Uri phoneUri = Uri.parse("tel:123");

    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri, mode: LaunchMode.externalApplication);
    } else {
      Get.defaultDialog(
        title: "Emergency Call",
        middleText: "This would call 123 on a real device.",
        textConfirm: "OK",
        onConfirm: () => Get.back(),
      );
    }
  }

  Future<void> sendLocation() async {
    try {
      /// 1️⃣ تأكد إن الخدمة شغالة
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        Get.snackbar("Location Disabled", "Please enable location services");
        return;
      }

      /// 2️⃣ طلب الصلاحية
      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.deniedForever) {
        Get.snackbar(
          "Permission Denied",
          "Location permission permanently denied",
        );
        return;
      }

      /// 3️⃣ الحصول على الموقع
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      double lat = position.latitude;
      double lng = position.longitude;

      /// 4️⃣ إنشاء لينك Google Maps
      String mapsLink =
          "https://www.google.com/maps/search/?api=1&query=$lat,$lng";

      /// 5️⃣ مشاركة الموقع
      await Share.share(
        "🚨 Emergency! This is my current location:\n$mapsLink",
      );
    } catch (e) {
      Get.snackbar("Error", "Failed to get location");
    }
  }

  Future<void> fetchNextAppointment() async {
    try {
      final userId = Supabase.instance.client.auth.currentUser?.id;
      if (userId == null) return;

      final appointmentsResponse = await Supabase.instance.client
          .from('appointments')
          .select()
          .eq('patient_id', userId)
          .neq('status', 'cancelled')
          .order('appointment_time', ascending: true);

      final doctorsResponse = await Supabase.instance.client
          .from('doctors')
          .select('user_id, full_name');

      List<Map<String, dynamic>> appointments = List<Map<String, dynamic>>.from(
        appointmentsResponse,
      );

      Map<String, String> doctorMap = {
        for (var doc in doctorsResponse) doc['user_id']: doc['full_name'],
      };

      for (var appointment in appointments) {
        appointment['doctor_name'] =
            doctorMap[appointment['doctor_id']] ?? "Unknown Doctor";
      }

      // جيب أقرب موعد من دلوقتي
      final now = DateTime.now();
      final upcoming = appointments.where((a) {
        final time = DateTime.tryParse(a['appointment_time'] ?? '');
        return time != null && time.isAfter(now);
      }).toList();

      nextAppointment.value = upcoming.isNotEmpty ? upcoming.first : null;
    } catch (e) {
      print("Error fetching next appointment: $e");
    }
  }
}
