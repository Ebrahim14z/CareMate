import 'package:caremate/controller/diagonsis_rev_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

// class DiagnosisScreen extends StatelessWidget {
//   DiagnosisScreen({super.key});

//   final controller = Get.put(DiagnosisController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xffF8FAFF),
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: GestureDetector(
//           onTap: () => Get.back(),
//           child: const Icon(
//             Icons.arrow_back_ios,
//             color: Color(0xff1E293B),
//             size: 20,
//           ),
//         ),
//         title: const Text(
//           "Doctor Review",
//           style: TextStyle(
//             color: Color(0xff1E293B),
//             fontWeight: FontWeight.bold,
//             fontSize: 18,
//           ),
//         ),
//       ),
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return const Center(
//             child: CircularProgressIndicator(color: Color(0xff2563EB)),
//           );
//         }

//         return SingleChildScrollView(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // ========== Doctor Card ==========
//               Container(
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(18),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.blue.withOpacity(0.07),
//                       blurRadius: 12,
//                       offset: const Offset(0, 4),
//                     ),
//                   ],
//                 ),
//                 child: Row(
//                   children: [
//                     Container(
//                       width: 56,
//                       height: 56,
//                       decoration: BoxDecoration(
//                         color: const Color(0xffEEF4FF),
//                         borderRadius: BorderRadius.circular(14),
//                       ),
//                       child: const Icon(
//                         Icons.person,
//                         color: Color(0xff2563EB),
//                         size: 30,
//                       ),
//                     ),
//                     const SizedBox(width: 14),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             controller.doctorName.value,
//                             style: const TextStyle(
//                               fontWeight: FontWeight.bold,
//                               fontSize: 16,
//                               color: Color(0xff1E293B),
//                             ),
//                           ),
//                           const SizedBox(height: 4),
//                           Text(
//                             controller.doctorSpecialty.value,
//                             style: const TextStyle(
//                               fontSize: 13,
//                               color: Color(0xff64748B),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     // Status badge
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 12,
//                         vertical: 6,
//                       ),
//                       decoration: BoxDecoration(
//                         color: const Color(0xffEEFDF4),
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                       child: Row(
//                         children: [
//                           Container(
//                             width: 7,
//                             height: 7,
//                             decoration: const BoxDecoration(
//                               color: Color(0xff22C55E),
//                               shape: BoxShape.circle,
//                             ),
//                           ),
//                           const SizedBox(width: 5),
//                           Text(
//                             controller.status.value,
//                             style: const TextStyle(
//                               fontSize: 12,
//                               fontWeight: FontWeight.w600,
//                               color: Color(0xff22C55E),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 16),

//               // ========== Date ==========
//               Row(
//                 children: [
//                   const Icon(
//                     Icons.calendar_today_outlined,
//                     size: 15,
//                     color: Color(0xff64748B),
//                   ),
//                   const SizedBox(width: 6),
//                   Text(
//                     "Reviewed on ${controller.diagnosisDate.value}",
//                     style: const TextStyle(
//                       fontSize: 13,
//                       color: Color(0xff64748B),
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 20),

//               // ========== Diagnosis Result ==========
//               const Text(
//                 "Diagnosis",
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Color(0xff1E293B),
//                 ),
//               ),
//               const SizedBox(height: 12),

//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(18),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(18),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.blue.withOpacity(0.07),
//                       blurRadius: 12,
//                       offset: const Offset(0, 4),
//                     ),
//                   ],
//                 ),
//                 child: Text(
//                   controller.diagnosisResult.value,
//                   style: const TextStyle(
//                     fontSize: 14,
//                     color: Color(0xff475569),
//                     height: 1.8,
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 20),

//               // ========== Action Button ==========
//               GestureDetector(
//                 onTap: () {},
//                 child: Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.symmetric(vertical: 16),
//                   decoration: BoxDecoration(
//                     gradient: const LinearGradient(
//                       colors: [Color(0xff2563EB), Color(0xff60A5FA)],
//                       begin: Alignment.centerLeft,
//                       end: Alignment.centerRight,
//                     ),
//                     borderRadius: BorderRadius.circular(16),
//                   ),
//                   child: const Center(
//                     child: Text(
//                       "Book Follow-up Appointment",
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                         fontSize: 15,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 30),
//             ],
//           ),
//         );
//       }),
//     );
//   }
// }
// class DiagnosisScreen extends StatelessWidget {
//   DiagnosisScreen({super.key});

//   final controller = Get.put(DiagnosisController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xffF8FAFF),
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: GestureDetector(
//           onTap: () => Get.back(),
//           child: const Icon(
//             Icons.arrow_back_ios,
//             color: Color(0xff1E293B),
//             size: 20,
//           ),
//         ),
//         title: const Text(
//           "Doctor Reviews",
//           style: TextStyle(
//             color: Color(0xff1E293B),
//             fontWeight: FontWeight.bold,
//             fontSize: 18,
//           ),
//         ),
//       ),
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return const Center(
//             child: CircularProgressIndicator(color: Color(0xff2563EB)),
//           );
//         }

//         return ListView.separated(
//           padding: const EdgeInsets.all(20),
//           itemCount: controller.reviews.length,
//           separatorBuilder: (_, __) => const SizedBox(height: 16),
//           itemBuilder: (context, index) {
//             final review = controller.reviews[index];
//             final isPending = review["status"] == "Pending";

//             return Container(
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(18),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.blue.withOpacity(0.07),
//                     blurRadius: 12,
//                     offset: const Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   if (review["imageUrl"] != null)
//                     ClipRRect(
//                       borderRadius: const BorderRadius.vertical(
//                         top: Radius.circular(18),
//                       ),
//                       child: Image.network(
//                         review["imageUrl"],
//                         height: 180,
//                         width: double.infinity,
//                         fit: BoxFit.cover,
//                       ),
//                     ),
//                   // ===== Doctor Info =====
//                   Padding(
//                     padding: const EdgeInsets.all(16),
//                     child: Row(
//                       children: [
//                         Container(
//                           width: 50,
//                           height: 50,
//                           decoration: BoxDecoration(
//                             color: const Color(0xffEEF4FF),
//                             borderRadius: BorderRadius.circular(14),
//                           ),
//                           child: const Icon(
//                             Icons.person,
//                             color: Color(0xff2563EB),
//                             size: 28,
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 review["doctorName"],
//                                 style: const TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 15,
//                                   color: Color(0xff1E293B),
//                                 ),
//                               ),
//                               const SizedBox(height: 3),
//                               Text(
//                                 review["specialty"],
//                                 style: const TextStyle(
//                                   fontSize: 12,
//                                   color: Color(0xff64748B),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         // Status badge
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 10,
//                             vertical: 5,
//                           ),
//                           decoration: BoxDecoration(
//                             color: isPending
//                                 ? const Color(0xffFFFBEB)
//                                 : const Color(0xffEEFDF4),
//                             borderRadius: BorderRadius.circular(20),
//                           ),
//                           child: Row(
//                             children: [
//                               Container(
//                                 width: 6,
//                                 height: 6,
//                                 decoration: BoxDecoration(
//                                   color: isPending
//                                       ? const Color(0xffF59E0B)
//                                       : const Color(0xff22C55E),
//                                   shape: BoxShape.circle,
//                                 ),
//                               ),
//                               const SizedBox(width: 4),
//                               Text(
//                                 review["status"],
//                                 style: TextStyle(
//                                   fontSize: 11,
//                                   fontWeight: FontWeight.w600,
//                                   color: isPending
//                                       ? const Color(0xffF59E0B)
//                                       : const Color(0xff22C55E),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   // ===== Divider =====
//                   const Divider(height: 1, color: Color(0xffF1F5F9)),

//                   // ===== Diagnosis Text =====
//                   Padding(
//                     padding: const EdgeInsets.all(16),
//                     child: Text(
//                       review["diagnosis"],
//                       style: TextStyle(
//                         fontSize: 13,
//                         color: isPending
//                             ? const Color(0xffF59E0B)
//                             : const Color(0xff475569),
//                         height: 1.7,
//                       ),
//                     ),
//                   ),

//                   // ===== Date + Button =====
//                   if (!isPending)
//                     Padding(
//                       padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Row(
//                             children: [
//                               const Icon(
//                                 Icons.calendar_today_outlined,
//                                 size: 13,
//                                 color: Color(0xff94A3B8),
//                               ),
//                               const SizedBox(width: 5),
//                               Text(
//                                 review["date"],
//                                 style: const TextStyle(
//                                   fontSize: 12,
//                                   color: Color(0xff94A3B8),
//                                 ),
//                               ),
//                             ],
//                           ),
//                           GestureDetector(
//                             onTap: () {},
//                             child: Container(
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 16,
//                                 vertical: 9,
//                               ),
//                               decoration: BoxDecoration(
//                                 gradient: const LinearGradient(
//                                   colors: [
//                                     Color(0xff2563EB),
//                                     Color(0xff60A5FA),
//                                   ],
//                                   begin: Alignment.centerLeft,
//                                   end: Alignment.centerRight,
//                                 ),
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               child: const Text(
//                                 "Book Follow-up",
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontWeight: FontWeight.w600,
//                                   fontSize: 12,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                 ],
//               ),
//             );
//           },
//         );
//       }),
//     );
//   }
// }

// class DiagnosisScreen extends StatelessWidget {
//   DiagnosisScreen({super.key});

//   final controller = Get.put(DiagnosisController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xffF8FAFF),
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: GestureDetector(
//           onTap: () => Get.back(),
//           child: const Icon(
//             Icons.arrow_back_ios,
//             color: Color(0xff1E293B),
//             size: 20,
//           ),
//         ),
//         title: const Text(
//           "Doctor Reviews",
//           style: TextStyle(
//             color: Color(0xff1E293B),
//             fontWeight: FontWeight.bold,
//             fontSize: 18,
//           ),
//         ),
//       ),
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return const Center(
//             child: CircularProgressIndicator(color: Color(0xff2563EB)),
//           );
//         }

//         // ✅ Empty state
//         if (controller.reviews.isEmpty) {
//           return const Center(
//             child: Text(
//               "No reviews yet",
//               style: TextStyle(color: Color(0xff64748B), fontSize: 14),
//             ),
//           );
//         }

//         return ListView.separated(
//           padding: const EdgeInsets.all(20),
//           itemCount: controller.reviews.length,
//           separatorBuilder: (_, __) => const SizedBox(height: 16),
//           itemBuilder: (context, index) {
//             final review = controller.reviews[index];
//             final isPending = review["status"] == "Pending";

//             return Container(
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(18),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.blue.withOpacity(0.07),
//                     blurRadius: 12,
//                     offset: const Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // ✅ Image Section (Safe)
//                   if (review["imageUrl"] != null &&
//                       review["imageUrl"].toString().isNotEmpty)
//                     ClipRRect(
//                       borderRadius: const BorderRadius.vertical(
//                         top: Radius.circular(18),
//                       ),
//                       child: Image.network(
//                         review["imageUrl"],
//                         height: 180,
//                         width: double.infinity,
//                         fit: BoxFit.cover,
//                         errorBuilder: (context, error, stackTrace) {
//                           return Container(
//                             height: 180,
//                             alignment: Alignment.center,
//                             color: Colors.grey[200],
//                             child: const Icon(
//                               Icons.broken_image,
//                               color: Colors.grey,
//                               size: 40,
//                             ),
//                           );
//                         },
//                       ),
//                     ),

//                   // ===== Doctor Info =====
//                   Padding(
//                     padding: const EdgeInsets.all(16),
//                     child: Row(
//                       children: [
//                         Container(
//                           width: 50,
//                           height: 50,
//                           decoration: BoxDecoration(
//                             color: const Color(0xffEEF4FF),
//                             borderRadius: BorderRadius.circular(14),
//                           ),
//                           child: const Icon(
//                             Icons.person,
//                             color: Color(0xff2563EB),
//                             size: 28,
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 review["doctorName"] ?? "",
//                                 style: const TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 15,
//                                   color: Color(0xff1E293B),
//                                 ),
//                               ),
//                               const SizedBox(height: 3),
//                               Text(
//                                 review["specialty"] ?? "",
//                                 style: const TextStyle(
//                                   fontSize: 12,
//                                   color: Color(0xff64748B),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 10,
//                             vertical: 5,
//                           ),
//                           decoration: BoxDecoration(
//                             color: isPending
//                                 ? const Color(0xffFFFBEB)
//                                 : const Color(0xffEEFDF4),
//                             borderRadius: BorderRadius.circular(20),
//                           ),
//                           child: Row(
//                             children: [
//                               Container(
//                                 width: 6,
//                                 height: 6,
//                                 decoration: BoxDecoration(
//                                   color: isPending
//                                       ? const Color(0xffF59E0B)
//                                       : const Color(0xff22C55E),
//                                   shape: BoxShape.circle,
//                                 ),
//                               ),
//                               const SizedBox(width: 4),
//                               Text(
//                                 review["status"] ?? "",
//                                 style: TextStyle(
//                                   fontSize: 11,
//                                   fontWeight: FontWeight.w600,
//                                   color: isPending
//                                       ? const Color(0xffF59E0B)
//                                       : const Color(0xff22C55E),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   const Divider(height: 1, color: Color(0xffF1F5F9)),

//                   // ===== Diagnosis Text =====
//                   Padding(
//                     padding: const EdgeInsets.all(16),
//                     child: Text(
//                       review["diagnosis"] ?? "",
//                       style: TextStyle(
//                         fontSize: 13,
//                         color: isPending
//                             ? const Color(0xffF59E0B)
//                             : const Color(0xff475569),
//                         height: 1.7,
//                       ),
//                     ),
//                   ),

//                   // ===== Date + Button =====
//                   if (!isPending)
//                     Padding(
//                       padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Row(
//                             children: [
//                               const Icon(
//                                 Icons.calendar_today_outlined,
//                                 size: 13,
//                                 color: Color(0xff94A3B8),
//                               ),
//                               const SizedBox(width: 5),
//                               Text(
//                                 review["date"] ?? "",
//                                 style: const TextStyle(
//                                   fontSize: 12,
//                                   color: Color(0xff94A3B8),
//                                 ),
//                               ),
//                             ],
//                           ),
//                           GestureDetector(
//                             onTap: () async {
//                               final pickedDate = await controller
//                                   .pickAppointmentDateTime(context);

//                               if (pickedDate != null) {
//                                 await controller.bookAppointment(
//                                   doctorId: review["doctorId"],
//                                   dateTime: pickedDate,
//                                 );
//                               }
//                             },
//                             child: Container(
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 16,
//                                 vertical: 9,
//                               ),
//                               decoration: BoxDecoration(
//                                 gradient: const LinearGradient(
//                                   colors: [
//                                     Color(0xff2563EB),
//                                     Color(0xff60A5FA),
//                                   ],
//                                 ),
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               child: const Text(
//                                 "Book Follow-up",
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontWeight: FontWeight.w600,
//                                   fontSize: 12,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                 ],
//               ),
//             );
//           },
//         );
//       }),
//     );
//   }
// }

class DiagnosisScreen extends StatelessWidget {
  DiagnosisScreen({super.key});

  final controller = Get.put(DiagnosisController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: const Icon(
            Icons.arrow_back_ios,
            color: Color(0xff1E293B),
            size: 20,
          ),
        ),
        title: const Text(
          "Doctor Reviews",
          style: TextStyle(
            color: Color(0xff1E293B),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xff2563EB)),
          );
        }

        if (controller.reviews.isEmpty) {
          return RefreshIndicator(
            onRefresh: controller.fetchReviews,
            child: ListView(
              children: const [
                SizedBox(height: 300),
                Center(
                  child: Text(
                    "No reviews yet",
                    style: TextStyle(color: Color(0xff64748B), fontSize: 14),
                  ),
                ),
              ],
            ),
          );
        }

        /// ✅ Pull To Refresh Added Here
        return RefreshIndicator(
          onRefresh: controller.fetchReviews,
          child: ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: controller.reviews.length,
            separatorBuilder: (_, __) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              final review = controller.reviews[index];
              final isPending = review["status"] == "Pending";

              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withOpacity(0.07),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (review["imageUrl"] != null &&
                        review["imageUrl"].toString().isNotEmpty)
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(18),
                        ),
                        child: Image.network(
                          review["imageUrl"],
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 180,
                              alignment: Alignment.center,
                              color: Colors.grey[200],
                              child: const Icon(
                                Icons.broken_image,
                                color: Colors.grey,
                                size: 40,
                              ),
                            );
                          },
                        ),
                      ),

                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: const Color(0xffEEF4FF),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(
                              Icons.person,
                              color: Color(0xff2563EB),
                              size: 28,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  review["doctorName"] ?? "",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                    color: Color(0xff1E293B),
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  review["specialty"] ?? "",
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Color(0xff64748B),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: isPending
                                  ? const Color(0xffFFFBEB)
                                  : const Color(0xffEEFDF4),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  decoration: BoxDecoration(
                                    color: isPending
                                        ? const Color(0xffF59E0B)
                                        : const Color(0xff22C55E),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  review["status"] ?? "",
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: isPending
                                        ? const Color(0xffF59E0B)
                                        : const Color(0xff22C55E),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Divider(height: 1, color: Color(0xffF1F5F9)),

                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        review["diagnosis"] ?? "",
                        style: TextStyle(
                          fontSize: 13,
                          color: isPending
                              ? const Color(0xffF59E0B)
                              : const Color(0xff475569),
                          height: 1.7,
                        ),
                      ),
                    ),

                    if (!isPending)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.calendar_today_outlined,
                                  size: 13,
                                  color: Color(0xff94A3B8),
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  review["date"] ?? "",
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Color(0xff94A3B8),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
