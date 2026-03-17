import 'package:caremate/core/class/statusrequest.dart';
import 'package:caremate/data/model/doctor_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:caremate/core/class/statusrequest.dart';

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
