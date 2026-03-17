// import 'package:caremate/data/model/doctor_model.dart';
// import 'package:caremate/view/widgets/find_doctor/doctor_card.dart';
// import 'package:flutter/material.dart';

// class DoctorsList extends StatelessWidget {
//   final List<DoctorModel> doctors;
//   const DoctorsList({super.key, required this.doctors});

//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       itemCount: doctors.length,
//       itemBuilder: (context, index) {
//         return DoctorCard(doctor: doctors[index]);
//       },
//     );
//   }
// }
import 'package:caremate/data/model/doctor_model.dart';
import 'package:caremate/view/widgets/find_doctor/doctor_card.dart';
import 'package:flutter/material.dart';

class DoctorsList extends StatelessWidget {
  final List<DoctorModel> doctors;

  const DoctorsList({super.key, required this.doctors});

  @override
  Widget build(BuildContext context) {
    if (doctors.isEmpty) {
      return const Center(
        child: Text("No doctors found", style: TextStyle(color: Colors.grey)),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.only(top: 10),
      itemCount: doctors.length,
      itemBuilder: (context, index) {
        return DoctorCard(doctor: doctors[index]);
      },
    );
  }
}
