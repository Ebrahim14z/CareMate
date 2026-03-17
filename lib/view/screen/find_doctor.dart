import 'package:caremate/controller/find_doctor_controller.dart';
import 'package:caremate/view/widgets/find_doctor/doctor_list.dart';
import 'package:caremate/view/widgets/find_doctor/search_widget.dart';
import 'package:caremate/view/widgets/find_doctor/specialist_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FindDoctorPage extends StatelessWidget {
  const FindDoctorPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(FindDoctorController());

    final specialties = [
      "Cardiology",
      "Neurology",
      "Orthopedic",
      "Ophthalmology",
    ];

    return Scaffold(
      backgroundColor: const Color(0xffF7F9FC),
      appBar: AppBar(
        title: const Text("Find Your Doctor"),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: GetBuilder<FindDoctorController>(
        builder: (controller) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            DoctorSearchBar(onChanged: controller.searchDoctor),
            const SizedBox(height: 20),
            SpecialtiesList(
              list: specialties,
              onTap: controller.filterSpecialty,
              selected: controller.selectedSpecialty.value,
            ),
            const SizedBox(height: 25),
            const Text(
              "Available Doctors",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            DoctorsList(doctors: controller.filteredDoctors),
          ],
        ),
      ),
    );
  }
}
