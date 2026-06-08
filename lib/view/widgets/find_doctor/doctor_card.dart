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
//       margin: const EdgeInsets.only(bottom: 16),
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(22),
//         boxShadow: [
//           BoxShadow(
//             blurRadius: 15,
//             offset: const Offset(0, 6),
//             color: Colors.black.withOpacity(.06),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           /// Doctor Image
//           Container(
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               border: Border.all(color: Colors.blue.shade100, width: 2),
//             ),
//             child: CircleAvatar(
//               radius: 32,
//               backgroundColor: Colors.grey.shade100,
//               backgroundImage: doctor.image != null
//                   ? NetworkImage(doctor.image!)
//                   : null,
//               child: doctor.image == null
//                   ? const Icon(Icons.person, size: 28)
//                   : null,
//             ),
//           ),

//           const SizedBox(width: 16),

//           /// Doctor Info
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   doctor.name,
//                   style: const TextStyle(
//                     fontSize: 17,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),

//                 const SizedBox(height: 3),

//                 Text(
//                   doctor.specialty,
//                   style: TextStyle(
//                     fontSize: 13,
//                     color: Colors.blue.shade700,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),

//                 const SizedBox(height: 4),

//                 Row(
//                   children: [
//                     const Icon(Icons.location_on, size: 14, color: Colors.grey),
//                     const SizedBox(width: 3),
//                     Expanded(
//                       child: Text(
//                         doctor.clinic,
//                         style: const TextStyle(
//                           fontSize: 12,
//                           color: Colors.grey,
//                         ),
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 6),

//                 Row(
//                   children: [
//                     const Icon(Icons.star, size: 16, color: Colors.orange),
//                     const SizedBox(width: 3),
//                     Text(
//                       doctor.rating.toString(),
//                       style: const TextStyle(fontWeight: FontWeight.w600),
//                     ),
//                   ],
//                 ),
//                 SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color.fromARGB(255, 39, 11, 247),
//                       padding: const EdgeInsets.symmetric(vertical: 12),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(14),
//                       ),
//                     ),
//                     onPressed: () async {
//                       final dateTime = await controller.pickAppointmentDateTime(
//                         context,
//                       );

//                       if (dateTime != null) {
//                         controller.bookAppointment(
//                           doctorId: doctor.userId,
//                           dateTime: dateTime,
//                         );
//                       }
//                     },
//                     child: const Text(
//                       "Book Appointment",
//                       style: TextStyle(color: Colors.white),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           /// Book Button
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
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            blurRadius: 15,
            offset: const Offset(0, 6),
            color: Colors.blue.withOpacity(.07),
          ),
        ],
      ),
      child: Column(
        children: [
          // Top gradient bar
          Container(
            height: 4,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xff2563EB), Color(0xff60A5FA)],
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(22),
                topRight: Radius.circular(22),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    // Doctor Image
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xffC5D5FF),
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blue.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: CircleAvatar(
                        radius: 34,
                        backgroundColor: const Color(0xffEEF4FF),
                        backgroundImage: doctor.image != null
                            ? NetworkImage(doctor.image!)
                            : null,
                        child: doctor.image == null
                            ? const Icon(
                                Icons.person,
                                size: 30,
                                color: Color(0xff2563EB),
                              )
                            : null,
                      ),
                    ),

                    const SizedBox(width: 14),

                    // Doctor Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            doctor.name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xff1E293B),
                            ),
                          ),

                          const SizedBox(height: 4),

                          // Specialty badge
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xffEEF4FF),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              doctor.specialty,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xff2563EB),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),

                          const SizedBox(height: 6),

                          // Location
                          Row(
                            children: [
                              const Icon(
                                Icons.location_on_outlined,
                                size: 14,
                                color: Color(0xff94A3B8),
                              ),
                              const SizedBox(width: 3),
                              Expanded(
                                child: Text(
                                  doctor.clinic,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Color(0xff64748B),
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // Stats Row
                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 14,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xffF8FAFF),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      // Rating
                      _statItem(
                        icon: Icons.star_rounded,
                        iconColor: Colors.orange,
                        value: doctor.rating.toStringAsFixed(1),
                        label: "Rating",
                      ),

                      // Divider
                      Container(
                        width: 1,
                        height: 30,
                        color: const Color(0xffE2E8F0),
                      ),

                      // Experience
                      _statItem(
                        icon: Icons.workspace_premium_outlined,
                        iconColor: const Color(0xff2563EB),
                        value: "${doctor.yearsOfExperience} yrs",
                        label: "Experience",
                      ),

                      // Divider
                      Container(
                        width: 1,
                        height: 30,
                        color: const Color(0xffE2E8F0),
                      ),

                      // Availability
                      _statItem(
                        icon: Icons.check_circle_outline_rounded,
                        iconColor: const Color(0xff22C55E),
                        value: doctor.isAvailable ? "Available" : "Busy",
                        label: "Status",
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                // Book Button
                GestureDetector(
                  onTap: () async {
                    final dateTime = await controller.pickAppointmentDateTime(
                      context,
                      doctor.userId, // ← أضيف الـ doctorId
                    );
                    if (dateTime != null) {
                      controller.bookAppointment(
                        doctorId: doctor.userId,
                        dateTime: dateTime,
                      );
                    }
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xff2563EB), Color(0xff60A5FA)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.calendar_today_outlined,
                            color: Colors.white,
                            size: 16,
                          ),
                          SizedBox(width: 8),
                          Text(
                            "Book Appointment",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statItem({
    required IconData icon,
    required Color iconColor,
    required String value,
    required String label,
  }) {
    return Column(
      children: [
        Icon(icon, color: iconColor, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: Color(0xff1E293B),
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: Color(0xff94A3B8)),
        ),
      ],
    );
  }
}
