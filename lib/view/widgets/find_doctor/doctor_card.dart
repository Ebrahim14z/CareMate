// import 'package:caremate/controller/find_doctor_controller.dart';
// import 'package:caremate/data/model/doctor_model.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class DoctorCard extends StatelessWidget {
//   final DoctorModel doctor;

//   const DoctorCard({super.key, required this.doctor});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<FindDoctorController>();

//     return Container(
//       margin: const EdgeInsets.only(bottom: 15),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(blurRadius: 10, color: Colors.grey.withOpacity(.1)),
//         ],
//       ),
//       child: Row(
//         children: [
//           CircleAvatar(
//             radius: 30,
//             backgroundImage: doctor.image != null
//                 ? NetworkImage(doctor.image!)
//                 : null,
//             child: doctor.image == null ? const Icon(Icons.person) : null,
//           ),
//           const SizedBox(width: 15),

//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   doctor.name,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 Text(doctor.specialty),
//                 Text(doctor.clinic, style: const TextStyle(color: Colors.grey)),
//                 const SizedBox(height: 5),
//                 Row(
//                   children: [
//                     const Icon(Icons.star, size: 16, color: Colors.orange),
//                     Text(" ${doctor.rating}"),
//                   ],
//                 ),
//               ],
//             ),
//           ),

//           ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: const Color(0xFF6A5AE0),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//             onPressed: () async {
//               final dateTime = await controller.pickAppointmentDateTime(
//                 context,
//               );

//               if (dateTime != null) {
//                 controller.bookAppointment(
//                   doctorId: doctor.userId,
//                   dateTime: dateTime,
//                 );
//               }
//             },
//             child: const Text("Book"),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:caremate/controller/find_doctor_controller.dart';
import 'package:caremate/data/model/doctor_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DoctorCard extends StatelessWidget {
  final DoctorModel doctor;

  const DoctorCard({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FindDoctorController>();

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            blurRadius: 15,
            offset: const Offset(0, 6),
            color: Colors.black.withOpacity(.06),
          ),
        ],
      ),
      child: Row(
        children: [
          /// Doctor Image
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.blue.shade100, width: 2),
            ),
            child: CircleAvatar(
              radius: 32,
              backgroundColor: Colors.grey.shade100,
              backgroundImage: doctor.image != null
                  ? NetworkImage(doctor.image!)
                  : null,
              child: doctor.image == null
                  ? const Icon(Icons.person, size: 28)
                  : null,
            ),
          ),

          const SizedBox(width: 16),

          /// Doctor Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  doctor.name,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  doctor.specialty,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.blue.shade700,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 4),

                Row(
                  children: [
                    const Icon(Icons.location_on, size: 14, color: Colors.grey),
                    const SizedBox(width: 3),
                    Expanded(
                      child: Text(
                        doctor.clinic,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                Row(
                  children: [
                    const Icon(Icons.star, size: 16, color: Colors.orange),
                    const SizedBox(width: 3),
                    Text(
                      doctor.rating.toString(),
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 39, 11, 247),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () async {
                      final dateTime = await controller.pickAppointmentDateTime(
                        context,
                      );

                      if (dateTime != null) {
                        controller.bookAppointment(
                          doctorId: doctor.userId,
                          dateTime: dateTime,
                        );
                      }
                    },
                    child: const Text(
                      "Book Appointment",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// Book Button
        ],
      ),
    );
  }
}
