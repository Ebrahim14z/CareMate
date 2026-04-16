// import 'package:get/get.dart';

// // class DiagnosisController extends GetxController {
// //   // Placeholder data مؤقتة
// //   final doctorName = "Dr. Ahmed Hassan".obs;
// //   final doctorSpecialty = "General Physician".obs;
// //   final diagnosisDate = "March 15, 2026".obs;
// //   final isLoading = false.obs;

// //   final diagnosisResult =
// //       """
// // Based on your submitted lab results and symptoms, the following has been identified:

// // 🔹 Primary Findings:
// // Mild elevation in white blood cell count suggesting a possible early-stage infection.

// // 🔹 Recommended Actions:
// // - Rest for 3–5 days
// // - Stay well hydrated
// // - Take prescribed antibiotics as directed

// // 🔹 Follow-up:
// // Schedule a follow-up appointment within 7 days if symptoms persist.
// //   """
// //           .obs;

// //   final status = "Reviewed".obs; // Reviewed / Pending
// // }
// class DiagnosisController extends GetxController {
//   final isLoading = false.obs;

//   // Placeholder list مؤقتة
//   final reviews = <Map<String, dynamic>>[
//     {
//       "doctorName": "Dr. Ahmed Hassan",
//       "specialty": "General Physician",
//       "date": "March 15, 2026",
//       "status": "Reviewed",
//       "diagnosis": """
// 🔹 Primary Findings:
// Mild elevation in white blood cell count suggesting a possible early-stage infection.

// 🔹 Recommended Actions:
// - Rest for 3–5 days
// - Stay well hydrated
// - Take prescribed antibiotics as directed

// 🔹 Follow-up:
// Schedule a follow-up within 7 days if symptoms persist.
//       """,
//     },
//     {
//       "doctorName": "Dr. Sara Mohamed",
//       "specialty": "Cardiologist",
//       "date": "March 16, 2026",
//       "status": "Reviewed",
//       "diagnosis": """
// 🔹 Primary Findings:
// ECG results show normal sinus rhythm. No significant abnormalities detected.

// 🔹 Recommended Actions:
// - Reduce caffeine intake
// - Light exercise 3x per week
// - Monitor blood pressure daily

// 🔹 Follow-up:
// Routine check-up in 30 days.
//       """,
//     },
//     {
//       "doctorName": "Dr. Khaled Nour",
//       "specialty": "Pulmonologist",
//       "date": "March 17, 2026",
//       "status": "Pending",
//       "diagnosis": "Review still in progress...",
//     },
//   ].obs;
// }
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';

class DiagnosisController extends GetxController {
  final supabase = Supabase.instance.client;

  var isLoading = false.obs;
  var reviews = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    fetchReviews();
    super.onInit();
  }

  // Future<void> fetchReviews() async {
  //   try {
  //     isLoading.value = true;

  //     final user = supabase.auth.currentUser;
  //     if (user == null) return;

  //     final response = await supabase
  //         .from('doctor_reviews')
  //         .select()
  //         .eq('patient_id', user.id)
  //         .order('created_at', ascending: false);

  //     // تجهيز البيانات عشان تمشي مع الـ UI القديم
  //     reviews.value = response.map<Map<String, dynamic>>((item) {
  //       return {
  //         "doctorName": item["doctor_name"],
  //         "specialty": item["specialty"],
  //         "diagnosis": item["diagnosis"],
  //         "status": item["status"],
  //         "date": DateFormat(
  //           'MMM dd, yyyy',
  //         ).format(DateTime.parse(item["created_at"])),
  //       };
  //     }).toList();
  //   } catch (e) {
  //     print("Error: $e");
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }

  Future<void> fetchReviews() async {
    try {
      isLoading.value = true;

      final user = supabase.auth.currentUser;
      if (user == null) return;

      final response = await supabase
          .from('doctor_reviews')
          .select()
          .eq('patient_id', user.id)
          .order('created_at', ascending: false);

      reviews.value = response.map<Map<String, dynamic>>((item) {
        return {
          "doctorName": item["doctor_name"],
          "specialty": item["specialty"],
          "diagnosis": item["diagnosis"],
          "status": item["status"],
          "date": DateTime.parse(
            item["created_at"],
          ).toString().substring(0, 10),
          "imageUrl": item["image_url"], // 👈 مباشرة من نفس الجدول
        };
      }).toList();
    } catch (e) {
      print("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future bookAppointment({
    required String doctorId,
    required DateTime dateTime,
  }) async {
    try {
      final patientId = supabase.auth.currentUser!.id;

      await supabase.from('appointments').insert({
        "doctor_id": doctorId,
        "patient_id": patientId,
        "appointment_time": dateTime.toIso8601String(),
        "status": "pending",
        "created_at": DateTime.now().toIso8601String(),
      });

      Get.snackbar(
        "Success",
        "Appointment booked successfully",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<DateTime?> pickAppointmentDateTime(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
      initialDate: DateTime.now(),
    );

    if (date == null) return null;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time == null) return null;

    return DateTime(date.year, date.month, date.day, time.hour, time.minute);
  }
}
