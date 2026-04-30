import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MyAppointmentsController extends GetxController {
  final supabase = Supabase.instance.client;

  List appointments = [];
  bool isLoading = true;

  @override
  void onInit() {
    fetchAppointments();
    super.onInit();
  }

  // Future<void> fetchAppointments() async {
  //   try {
  //     isLoading = true;
  //     update();

  //     final userId = supabase.auth.currentUser!.id;

  //     /// 1️⃣ نجيب المواعيد الخاصة بالمريض
  //     final appointmentsResponse = await supabase
  //         .from('appointments')
  //         .select()
  //         .eq('patient_id', userId)
  //         .order('appointment_time', ascending: false);

  //     /// 2️⃣ نجيب الدكاترة
  //     final doctorsResponse = await supabase
  //         .from('doctors')
  //         .select('user_id, full_name');

  //     List tempAppointments = List.from(appointmentsResponse);
  //     List doctors = List.from(doctorsResponse);

  //     /// 3️⃣ Manual Join
  //     for (var appointment in tempAppointments) {
  //       final doctor = doctors.firstWhere(
  //         (doc) =>
  //             doc["user_id"].toString() == appointment["doctor_id"].toString(),
  //         orElse: () => {},
  //       );

  //       appointment["doctor_name"] = doctor["full_name"] ?? "Unknown Doctor";
  //     }

  //     appointments = tempAppointments;
  //   } catch (e) {
  //     print("Error fetching appointments: $e");
  //   } finally {
  //     isLoading = false;
  //     update();
  //   }
  // }
  // Future<void> fetchAppointments() async {
  //   try {
  //     isLoading = true;

  //     final userId = supabase.auth.currentUser!.id;

  //     /// 1️⃣ هات المواعيد
  //     final appointmentsResponse = await supabase
  //         .from('appointments')
  //         .select()
  //         .eq('patient_id', userId)
  //         .order('appointment_time', ascending: false);

  //     /// 2️⃣ هات الدكاترة
  //     final doctorsResponse = await supabase
  //         .from('doctors')
  //         .select('user_id, full_name');

  //     List tempAppointments = List.from(appointmentsResponse);
  //     List doctors = List.from(doctorsResponse);
  //     print("Appointments:");
  //     print(tempAppointments);

  //     print("Doctors:");
  //     print(doctors);

  //     /// 3️⃣ اعمل manual join صح
  //     for (var appointment in tempAppointments) {
  //       final doctor = doctors.firstWhere(
  //         (doc) => doc["user_id"] == appointment["doctor_id"],

  //         orElse: () => {},
  //       );

  //       appointment["doctor_name"] = doctor.isNotEmpty
  //           ? doctor["full_name"]
  //           : "Unknown Doctor";
  //     }

  //     appointments = tempAppointments;
  //   } catch (e) {
  //     print("Error fetching appointments: $e");
  //   } finally {
  //     isLoading = false;
  //     update();
  //   }
  // }
  Future<void> fetchAppointments() async {
    try {
      isLoading = true;
      update();

      final userId = supabase.auth.currentUser!.id;

      final appointmentsResponse = await supabase
          .from('appointments')
          .select()
          .eq('patient_id', userId)
          .order('appointment_time', ascending: false);

      final doctorsResponse = await supabase
          .from('doctors')
          .select('user_id, full_name');

      List<Map<String, dynamic>> tempAppointments =
          List<Map<String, dynamic>>.from(appointmentsResponse);

      List<Map<String, dynamic>> doctors = List<Map<String, dynamic>>.from(
        doctorsResponse,
      );

      /// 🔥 نحول الدكاترة لـ Map علشان البحث يبقى أسرع ومضمون
      Map<String, String> doctorMap = {
        for (var doc in doctors) doc['user_id']: doc['full_name'],
      };

      /// 🔥 نضيف اسم الدكتور لكل موعد
      for (var appointment in tempAppointments) {
        String doctorId = appointment['doctor_id'];

        appointment['doctor_name'] = doctorMap[doctorId] ?? "Unknown Doctor";
      }

      appointments = tempAppointments;

      print("Final Appointments: $appointments");
    } catch (e) {
      print("Error fetching appointments: $e");
    } finally {
      isLoading = false;
      update();
    }
  }

  void removeFromUI(int index) {
    appointments.removeAt(index);
    update(); // علشان يحصل rebuild
  }
}
