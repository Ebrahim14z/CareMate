// import 'package:caremate/core/class/statusrequest.dart';
// import 'package:caremate/data/model/doctor_model.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';
// import 'package:caremate/core/class/statusrequest.dart';

// class FindDoctorController extends GetxController {
//   final supabase = Supabase.instance.client;

//   List<DoctorModel> allDoctors = [];
//   List<DoctorModel> filteredDoctors = [];

//   RxString search = "".obs;
//   RxString selectedSpecialty = "".obs;

//   StatusRequest status = StatusRequest.none;

//   @override
//   void onInit() {
//     fetchDoctors();
//     super.onInit();
//   }

//   Future fetchDoctors() async {
//     status = StatusRequest.loading;
//     update();

//     final res = await supabase
//         .from("doctors")
//         .select()
//         .eq("is_available", true)
//         .order("rating", ascending: false);

//     allDoctors = (res as List).map((e) => DoctorModel.fromJson(e)).toList();

//     filteredDoctors = allDoctors;

//     status = StatusRequest.success;
//     update();
//   }

//   void searchDoctor(String value) {
//     search.value = value;

//     filteredDoctors = allDoctors.where((doc) {
//       return doc.name.toLowerCase().contains(value.toLowerCase()) ||
//           doc.specialty.toLowerCase().contains(value.toLowerCase()) ||
//           doc.clinic.toLowerCase().contains(value.toLowerCase());
//     }).toList();

//     update();
//   }

//   void filterSpecialty(String specialty) {
//     if (selectedSpecialty.value == specialty) {
//       selectedSpecialty.value = "";
//       filteredDoctors = allDoctors;
//     } else {
//       selectedSpecialty.value = specialty;
//       filteredDoctors = allDoctors
//           .where((e) => e.specialty == specialty)
//           .toList();
//     }

//     update();
//   }

//   Future<DateTime?> pickAppointmentDateTime(BuildContext context) async {
//     final date = await showDatePicker(
//       context: context,
//       firstDate: DateTime.now(),
//       lastDate: DateTime(2030),
//       initialDate: DateTime.now(),
//     );

//     if (date == null) return null;

//     final time = await showTimePicker(
//       context: context,
//       initialTime: TimeOfDay.now(),
//     );

//     if (time == null) return null;

//     return DateTime(date.year, date.month, date.day, time.hour, time.minute);
//   }

//   Future<void> bookAppointment({
//     required String doctorId,
//     required DateTime dateTime,
//   }) async {
//     try {
//       final user = supabase.auth.currentUser;

//       if (user == null) {
//         Get.snackbar("Error", "You must login first");
//         return;
//       }

//       await supabase.from("appointments").insert({
//         "doctor_id": doctorId,
//         "patient_id": user.id,
//         "appointment_time": dateTime.toIso8601String(),
//         "status": "pending",
//       });

//       Get.snackbar("Success", "Appointment booked successfully");
//     } catch (e) {
//       Get.snackbar("Error", e.toString());
//     }
//   }
// }

import 'package:caremate/core/class/statusrequest.dart';
import 'package:caremate/data/model/doctor_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class FindDoctorController extends GetxController {
  final supabase = Supabase.instance.client;

  List<DoctorModel> allDoctors = [];
  List<DoctorModel> filteredDoctors = [];

  RxString search = "".obs;
  RxString selectedSpecialty = "".obs;

  StatusRequest status = StatusRequest.none;

  @override
  void onInit() {
    fetchDoctors();
    super.onInit();
  }

  Future fetchDoctors() async {
    status = StatusRequest.loading;
    update();

    final res = await supabase
        .from("doctors")
        .select()
        .eq("is_available", true)
        .order("rating", ascending: false);

    allDoctors = (res as List).map((e) => DoctorModel.fromJson(e)).toList();
    filteredDoctors = allDoctors;

    status = StatusRequest.success;
    update();
  }

  void searchDoctor(String value) {
    search.value = value;

    filteredDoctors = allDoctors.where((doc) {
      return doc.name.toLowerCase().contains(value.toLowerCase()) ||
          doc.specialty.toLowerCase().contains(value.toLowerCase()) ||
          doc.clinic.toLowerCase().contains(value.toLowerCase());
    }).toList();

    update();
  }

  void filterSpecialty(String specialty) {
    if (selectedSpecialty.value == specialty) {
      selectedSpecialty.value = "";
      filteredDoctors = allDoctors;
    } else {
      selectedSpecialty.value = specialty;
      filteredDoctors = allDoctors
          .where((e) => e.specialty == specialty)
          .toList();
    }

    update();
  }

  // ===== جيب مواعيد الدكتور المتاحة =====
  Future<List<Map<String, dynamic>>> fetchDoctorAvailability(
    String doctorId,
  ) async {
    try {
      final response = await supabase
          .from('doctor_availability')
          .select('*')
          .eq('doctor_id', doctorId)
          .eq('is_available', true);

      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print("Error fetching availability: $e");
      return [];
    }
  }

  Future<List<DateTime>> fetchBookedSlots(
    String doctorId,
    DateTime date,
  ) async {
    try {
      final startOfDay = DateTime(date.year, date.month, date.day);
      final endOfDay = DateTime(date.year, date.month, date.day, 23, 59, 59);

      final response = await supabase
          .from('appointments')
          .select('appointment_time')
          .eq('doctor_id', doctorId)
          .neq('status', 'cancelled')
          .gte('appointment_time', startOfDay.toIso8601String())
          .lte('appointment_time', endOfDay.toIso8601String());

      return (response as List)
          .map((a) => DateTime.parse(a['appointment_time']))
          .toList();
    } catch (e) {
      print("Error fetching booked slots: $e");
      return [];
    }
  }

  // ===== اختيار الموعد =====
  // Future<DateTime?> pickAppointmentDateTime(
  //   BuildContext context,
  //   String doctorId,
  // ) async {
  //   // جيب المواعيد المتاحة
  //   final availability = await fetchDoctorAvailability(doctorId);

  //   if (availability.isEmpty) {
  //     Get.snackbar(
  //       "Sorry",
  //       "No available slots for this doctor",
  //       backgroundColor: const Color(0xffFFFBEB),
  //       colorText: const Color(0xffF59E0B),
  //       snackPosition: SnackPosition.BOTTOM,
  //     );
  //     return null;
  //   }

  //   // أيام الأسبوع المتاحة
  //   final availableDays = availability
  //       .map((a) => a['day_of_week'] as int)
  //       .toList();
  //   // قبل showDatePicker أضيف الكود ده
  //   DateTime findFirstAvailableDate(List<int> availableDays) {
  //     DateTime date = DateTime.now();
  //     for (int i = 0; i < 7; i++) {
  //       final dartToSupabase = date.weekday == 7 ? 0 : date.weekday;
  //       if (availableDays.contains(dartToSupabase)) {
  //         return date;
  //       }
  //       date = date.add(const Duration(days: 1));
  //     }
  //     return DateTime.now();
  //   }

  //   // اختيار اليوم
  //   final firstAvailable = findFirstAvailableDate(availableDays);

  //   final date = await showDatePicker(
  //     context: context,
  //     firstDate: DateTime.now(),
  //     lastDate: DateTime(2030),
  //     initialDate: firstAvailable, // ← بدل DateTime.now()
  //     selectableDayPredicate: (day) {
  //       final dartToSupabase = day.weekday == 7 ? 0 : day.weekday;
  //       return availableDays.contains(dartToSupabase);
  //     },
  //     builder: (context, child) {
  //       return Theme(
  //         data: Theme.of(context).copyWith(
  //           colorScheme: const ColorScheme.light(
  //             primary: Color(0xff2563EB),
  //             onPrimary: Colors.white,
  //             surface: Colors.white,
  //           ),
  //         ),
  //         child: child!,
  //       );
  //     },
  //   );

  //   // if (date == null) return null;

  //   // // جيب الـ availability بتاع اليوم ده
  //   // final dartToSupabase = date.weekday == 7 ? 0 : date.weekday;
  //   // final dayAvailability = availability.firstWhere(
  //   //   (a) => a['day_of_week'] == dartToSupabase,
  //   // );
  //   if (date == null) return null;

  //   // ← أضيف السطر ده بس
  //   final bookedSlots = await fetchBookedSlots(doctorId, date);
  //   print("=== BOOKED SLOTS: $bookedSlots ===");

  //   // جيب الـ availability بتاع اليوم ده
  //   final dartToSupabase = date.weekday == 7 ? 0 : date.weekday;
  //   final dayAvailability = availability.firstWhere(
  //     (a) => a['day_of_week'] == dartToSupabase,
  //   );
  //   // parse الوقت
  //   final startParts = (dayAvailability['start_time'] as String).split(':');
  //   final endParts = (dayAvailability['end_time'] as String).split(':');

  //   final startHour = int.parse(startParts[0]);
  //   final startMinute = int.parse(startParts[1]);
  //   final endHour = int.parse(endParts[0]);
  //   final endMinute = int.parse(endParts[1]);

  //   // اعمل list بالأوقات المتاحة كل 30 دقيقة
  //   // final slots = <TimeOfDay>[];
  //   // for (int h = startHour; h <= endHour; h++) {
  //   //   for (int m = 0; m < 60; m += 30) {
  //   //     if (h == endHour && m > endMinute) break;
  //   //     if (h == startHour && m < startMinute) continue;
  //   //     slots.add(TimeOfDay(hour: h, minute: m));
  //   //   }
  //   // }
  //   final slots = <TimeOfDay>[];
  //   for (int h = startHour; h <= endHour; h++) {
  //     for (int m = 0; m < 60; m += 30) {
  //       if (h == endHour && m > endMinute) break;
  //       if (h == startHour && m < startMinute) continue;

  //       final slotDateTime = DateTime(date.year, date.month, date.day, h, m);
  //       print("=== SLOT: $slotDateTime ===");
  //       print(
  //         "=== IS BOOKED: ${bookedSlots.any((booked) => booked.hour == slotDateTime.hour && booked.minute == slotDateTime.minute)} ===",
  //       );

  //       final isBooked = bookedSlots.any(
  //         (booked) =>
  //             booked.hour == slotDateTime.hour &&
  //             booked.minute == slotDateTime.minute,
  //       );

  //       if (!isBooked) {
  //         slots.add(TimeOfDay(hour: h, minute: m));
  //       }
  //     }
  //   }
  //   // اظهر Bottom Sheet بالأوقات المتاحة
  //   final selectedTime = await showModalBottomSheet<TimeOfDay>(
  //     context: context,
  //     backgroundColor: Colors.white,
  //     isScrollControlled: true,
  //     shape: const RoundedRectangleBorder(
  //       borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
  //     ),
  //     builder: (context) {
  //       return Padding(
  //         padding: const EdgeInsets.all(20),
  //         child: Column(
  //           mainAxisSize: MainAxisSize.min,
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             // Handle
  //             Center(
  //               child: Container(
  //                 width: 40,
  //                 height: 4,
  //                 decoration: BoxDecoration(
  //                   color: Colors.grey.shade300,
  //                   borderRadius: BorderRadius.circular(10),
  //                 ),
  //               ),
  //             ),
  //             const SizedBox(height: 16),

  //             const Text(
  //               "Available Time Slots",
  //               style: TextStyle(
  //                 fontSize: 17,
  //                 fontWeight: FontWeight.bold,
  //                 color: Color(0xff1E293B),
  //               ),
  //             ),

  //             const SizedBox(height: 4),

  //             Text(
  //               "From ${_formatHour(startHour, startMinute)} to ${_formatHour(endHour, endMinute)}",
  //               style: const TextStyle(fontSize: 13, color: Color(0xff94A3B8)),
  //             ),

  //             const SizedBox(height: 16),

  //             // Time slots grid
  //             GridView.builder(
  //               shrinkWrap: true,
  //               physics: const NeverScrollableScrollPhysics(),
  //               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
  //                 crossAxisCount: 3,
  //                 childAspectRatio: 2.5,
  //                 crossAxisSpacing: 10,
  //                 mainAxisSpacing: 10,
  //               ),
  //               itemCount: slots.length,
  //               itemBuilder: (context, index) {
  //                 final slot = slots[index];
  //                 return GestureDetector(
  //                   onTap: () => Navigator.pop(context, slot),
  //                   child: Container(
  //                     decoration: BoxDecoration(
  //                       gradient: const LinearGradient(
  //                         colors: [Color(0xff2563EB), Color(0xff60A5FA)],
  //                         begin: Alignment.centerLeft,
  //                         end: Alignment.centerRight,
  //                       ),
  //                       borderRadius: BorderRadius.circular(10),
  //                     ),
  //                     child: Center(
  //                       child: Text(
  //                         _formatHour(slot.hour, slot.minute),
  //                         style: const TextStyle(
  //                           color: Colors.white,
  //                           fontWeight: FontWeight.w600,
  //                           fontSize: 13,
  //                         ),
  //                       ),
  //                     ),
  //                   ),
  //                 );
  //               },
  //             ),

  //             const SizedBox(height: 20),
  //           ],
  //         ),
  //       );
  //     },
  //   );

  //   if (selectedTime == null) return null;

  //   return DateTime(
  //     date.year,
  //     date.month,
  //     date.day,
  //     selectedTime.hour,
  //     selectedTime.minute,
  //   );
  // }
  //   Future<DateTime?> pickAppointmentDateTime(
  //   BuildContext context,
  //   String doctorId,
  // ) async {
  //   final availability = await fetchDoctorAvailability(doctorId);

  //   if (availability.isEmpty) {
  //     Get.snackbar(
  //       "Sorry",
  //       "No available slots for this doctor",
  //       backgroundColor: const Color(0xffFFFBEB),
  //       colorText: const Color(0xffF59E0B),
  //       snackPosition: SnackPosition.BOTTOM,
  //     );
  //     return null;
  //   }

  //   final availableDays = availability
  //       .map((a) => a['day_of_week'] as int)
  //       .toList();

  //   DateTime findFirstAvailableDate(List<int> availableDays) {
  //     DateTime date = DateTime.now();
  //     for (int i = 0; i < 7; i++) {
  //       final dartToSupabase = date.weekday == 7 ? 0 : date.weekday;
  //       if (availableDays.contains(dartToSupabase)) {
  //         return date;
  //       }
  //       date = date.add(const Duration(days: 1));
  //     }
  //     return DateTime.now();
  //   }

  //   final firstAvailable = findFirstAvailableDate(availableDays);

  //   final date = await showDatePicker(
  //     context: context,
  //     firstDate: DateTime.now(),
  //     lastDate: DateTime(2030),
  //     initialDate: firstAvailable,
  //     selectableDayPredicate: (day) {
  //       final dartToSupabase = day.weekday == 7 ? 0 : day.weekday;
  //       return availableDays.contains(dartToSupabase);
  //     },
  //     builder: (context, child) {
  //       return Theme(
  //         data: Theme.of(context).copyWith(
  //           colorScheme: const ColorScheme.light(
  //             primary: Color(0xff2563EB),
  //             onPrimary: Colors.white,
  //             surface: Colors.white,
  //           ),
  //         ),
  //         child: child!,
  //       );
  //     },
  //   );

  //   if (date == null) return null;

  //   final bookedSlots = await fetchBookedSlots(doctorId, date);

  //   final dartToSupabase = date.weekday == 7 ? 0 : date.weekday;
  //   final dayAvailability = availability.firstWhere(
  //     (a) => a['day_of_week'] == dartToSupabase,
  //   );

  //   final startParts = (dayAvailability['start_time'] as String).split(':');
  //   final endParts = (dayAvailability['end_time'] as String).split(':');

  //   final startHour = int.parse(startParts[0]);
  //   final startMinute = int.parse(startParts[1]);
  //   final endHour = int.parse(endParts[0]);
  //   final endMinute = int.parse(endParts[1]);

  //   // ← الـ slots بتتبنى قبل الـ bottom sheet
  //   final slots = <TimeOfDay>[];
  //   for (int h = startHour; h <= endHour; h++) {
  //     for (int m = 0; m < 60; m += 30) {
  //       if (h == endHour && m > endMinute) break;
  //       if (h == startHour && m < startMinute) continue;

  //       final slotDateTime = DateTime(date.year, date.month, date.day, h, m);
  //       final isBooked = bookedSlots.any(
  //         (booked) =>
  //             booked.hour == slotDateTime.hour &&
  //             booked.minute == slotDateTime.minute,
  //       );

  //       if (!isBooked) {
  //         slots.add(TimeOfDay(hour: h, minute: m));
  //       }
  //     }
  //   }

  //   // ← لو مفيش slots متاحة
  //   if (slots.isEmpty) {
  //     Get.snackbar(
  //       "Sorry",
  //       "No available slots on this day",
  //       backgroundColor: const Color(0xffFFFBEB),
  //       colorText: const Color(0xffF59E0B),
  //       snackPosition: SnackPosition.BOTTOM,
  //     );
  //     return null;
  //   }

  //   final selectedTime = await showModalBottomSheet<TimeOfDay>(
  //     context: context,
  //     backgroundColor: Colors.white,
  //     isScrollControlled: true,
  //     shape: const RoundedRectangleBorder(
  //       borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
  //     ),
  //     builder: (context) {
  //       return Padding(
  //         padding: const EdgeInsets.all(20),
  //         child: Column(
  //           mainAxisSize: MainAxisSize.min,
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             Center(
  //               child: Container(
  //                 width: 40,
  //                 height: 4,
  //                 decoration: BoxDecoration(
  //                   color: Colors.grey.shade300,
  //                   borderRadius: BorderRadius.circular(10),
  //                 ),
  //               ),
  //             ),
  //             const SizedBox(height: 16),
  //             const Text(
  //               "Available Time Slots",
  //               style: TextStyle(
  //                 fontSize: 17,
  //                 fontWeight: FontWeight.bold,
  //                 color: Color(0xff1E293B),
  //               ),
  //             ),
  //             const SizedBox(height: 4),
  //             Text(
  //               "From ${_formatHour(startHour, startMinute)} to ${_formatHour(endHour, endMinute)}",
  //               style: const TextStyle(
  //                 fontSize: 13,
  //                 color: Color(0xff94A3B8),
  //               ),
  //             ),
  //             const SizedBox(height: 16),
  //             GridView.builder(
  //               shrinkWrap: true,
  //               physics: const NeverScrollableScrollPhysics(),
  //               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
  //                 crossAxisCount: 3,
  //                 childAspectRatio: 2.5,
  //                 crossAxisSpacing: 10,
  //                 mainAxisSpacing: 10,
  //               ),
  //               itemCount: slots.length,
  //               itemBuilder: (context, index) {
  //                 final slot = slots[index];
  //                 return GestureDetector(
  //                   onTap: () => Navigator.pop(context, slot),
  //                   child: Container(
  //                     decoration: BoxDecoration(
  //                       gradient: const LinearGradient(
  //                         colors: [Color(0xff2563EB), Color(0xff60A5FA)],
  //                         begin: Alignment.centerLeft,
  //                         end: Alignment.centerRight,
  //                       ),
  //                       borderRadius: BorderRadius.circular(10),
  //                     ),
  //                     child: Center(
  //                       child: Text(
  //                         _formatHour(slot.hour, slot.minute),
  //                         style: const TextStyle(
  //                           color: Colors.white,
  //                           fontWeight: FontWeight.w600,
  //                           fontSize: 13,
  //                         ),
  //                       ),
  //                     ),
  //                   ),
  //                 );
  //               },
  //             ),
  //             const SizedBox(height: 20),
  //           ],
  //         ),
  //       );
  //     },
  //   );

  //   if (selectedTime == null) return null;

  //   return DateTime(
  //     date.year,
  //     date.month,
  //     date.day,
  //     selectedTime.hour,
  //     selectedTime.minute,
  //   );
  // }
  Future<DateTime?> pickAppointmentDateTime(
    BuildContext context,
    String doctorId,
  ) async {
    final availability = await fetchDoctorAvailability(doctorId);

    if (availability.isEmpty) {
      Get.snackbar(
        "Sorry",
        "No available slots for this doctor",
        backgroundColor: const Color(0xffFFFBEB),
        colorText: const Color(0xffF59E0B),
        snackPosition: SnackPosition.BOTTOM,
      );
      return null;
    }

    final availableDays = availability
        .map((a) => a['day_of_week'] as int)
        .toList();

    DateTime findFirstAvailableDate(List<int> availableDays) {
      DateTime date = DateTime.now();
      for (int i = 0; i < 7; i++) {
        final dartToSupabase = date.weekday == 7 ? 0 : date.weekday;
        if (availableDays.contains(dartToSupabase)) {
          return date;
        }
        date = date.add(const Duration(days: 1));
      }
      return DateTime.now();
    }

    final firstAvailable = findFirstAvailableDate(availableDays);

    final date = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      initialDate: firstAvailable,
      selectableDayPredicate: (day) {
        final dartToSupabase = day.weekday == 7 ? 0 : day.weekday;
        return availableDays.contains(dartToSupabase);
      },
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xff2563EB),
              onPrimary: Colors.white,
              surface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (date == null) return null;

    final bookedSlots = await fetchBookedSlots(doctorId, date);

    final dartToSupabase = date.weekday == 7 ? 0 : date.weekday;
    final dayAvailability = availability.firstWhere(
      (a) => a['day_of_week'] == dartToSupabase,
    );

    final startParts = (dayAvailability['start_time'] as String).split(':');
    final endParts = (dayAvailability['end_time'] as String).split(':');

    final startHour = int.parse(startParts[0]);
    final startMinute = int.parse(startParts[1]);
    final endHour = int.parse(endParts[0]);
    final endMinute = int.parse(endParts[1]);

    final slots = <TimeOfDay>[];
    for (int h = startHour; h <= endHour; h++) {
      for (int m = 0; m < 60; m += 30) {
        if (h == endHour && m > endMinute) break;
        if (h == startHour && m < startMinute) continue;

        final slotDateTime = DateTime(date.year, date.month, date.day, h, m);
        final isBooked = bookedSlots.any(
          (booked) =>
              booked.hour == slotDateTime.hour &&
              booked.minute == slotDateTime.minute,
        );

        if (!isBooked) {
          slots.add(TimeOfDay(hour: h, minute: m));
        }
      }
    }

    if (slots.isEmpty) {
      Get.snackbar(
        "Sorry",
        "No available slots on this day",
        backgroundColor: const Color(0xffFFFBEB),
        colorText: const Color(0xffF59E0B),
        snackPosition: SnackPosition.BOTTOM,
      );
      return null;
    }

    final now = DateTime.now();

    final selectedTime = await showModalBottomSheet<TimeOfDay>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "Available Time Slots",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff1E293B),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "From ${_formatHour(startHour, startMinute)} to ${_formatHour(endHour, endMinute)}",
                style: const TextStyle(fontSize: 13, color: Color(0xff94A3B8)),
              ),
              const SizedBox(height: 16),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 2.5,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: slots.length,
                itemBuilder: (context, index) {
                  final slot = slots[index];

                  // تحقق لو الوقت فات
                  final slotDateTime = DateTime(
                    date.year,
                    date.month,
                    date.day,
                    slot.hour,
                    slot.minute,
                  );
                  final isPast = slotDateTime.isBefore(now);

                  return GestureDetector(
                    onTap: isPast ? null : () => Navigator.pop(context, slot),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: isPast
                            ? null
                            : const LinearGradient(
                                colors: [Color(0xff2563EB), Color(0xff60A5FA)],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                        color: isPast ? const Color(0xffE2E8F0) : null,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          _formatHour(slot.hour, slot.minute),
                          style: TextStyle(
                            color: isPast
                                ? const Color(0xff94A3B8)
                                : Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );

    if (selectedTime == null) return null;

    return DateTime(
      date.year,
      date.month,
      date.day,
      selectedTime.hour,
      selectedTime.minute,
    );
  }

  String _formatHour(int hour, int minute) {
    final period = hour >= 12 ? "PM" : "AM";
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    final displayMinute = minute.toString().padLeft(2, '0');
    return "$displayHour:$displayMinute $period";
  }

  Future<void> bookAppointment({
    required String doctorId,
    required DateTime dateTime,
  }) async {
    try {
      final user = supabase.auth.currentUser;

      if (user == null) {
        Get.snackbar("Error", "You must login first");
        return;
      }

      await supabase.from("appointments").insert({
        "doctor_id": doctorId,
        "patient_id": user.id,
        "appointment_time": dateTime.toIso8601String(),
        "status": "pending",
      });

      Get.snackbar(
        "Success",
        "Appointment booked successfully",
        backgroundColor: const Color(0xffEEFDF4),
        colorText: const Color(0xff22C55E),
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }
}
