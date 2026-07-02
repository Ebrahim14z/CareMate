// // import 'package:flutter/material.dart';
// // import 'package:flutter/widgets.dart';

// // class AiResultCard2 extends StatelessWidget {
// //   final String diagnosis;
// //   final VoidCallback onFindDoctor;
// //   final VoidCallback onClose;

// //   const AiResultCard2({
// //     super.key,
// //     required this.diagnosis,
// //     required this.onFindDoctor,
// //     required this.onClose,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Card(
// //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
// //       elevation: 4,
// //       child: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             /// header
// //             Row(
// //               children: [
// //                 const Icon(Icons.health_and_safety, color: Colors.green),
// //                 const SizedBox(width: 8),
// //                 const Text(
// //                   "AI Diagnosis",
// //                   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
// //                 ),
// //                 const Spacer(),

// //                 /// ❌ close button
// //                 IconButton(onPressed: onClose, icon: const Icon(Icons.close)),
// //               ],
// //             ),

// //             const SizedBox(height: 12),

// //             /// diagnosis text
// //             Container(
// //               constraints: const BoxConstraints(maxHeight: 150),
// //               child: SingleChildScrollView(
// //                 child: Text(
// //                   diagnosis,
// //                   style: const TextStyle(fontSize: 15, height: 1.5),
// //                 ),
// //               ),
// //             ),

// //             const SizedBox(height: 12),

// //             /// warning
// //             Container(
// //               padding: const EdgeInsets.all(10),
// //               decoration: BoxDecoration(
// //                 color: Colors.orange.shade50,
// //                 borderRadius: BorderRadius.circular(12),
// //               ),
// //               child: const Row(
// //                 children: [
// //                   Icon(Icons.warning_amber, color: Colors.orange),
// //                   SizedBox(width: 8),
// //                   Expanded(
// //                     child: Text(
// //                       "This result is AI-based and not a final medical diagnosis.",
// //                       style: TextStyle(fontSize: 12),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),

// //             const SizedBox(height: 14),

// //             /// button
// //             SizedBox(
// //               width: double.infinity,
// //               child: ElevatedButton(
// //                 onPressed: onFindDoctor,
// //                 child: const Text("Find Doctor"),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'package:flutter/material.dart';

// class AiResultCard2 extends StatelessWidget {
//   final String diagnosis;
//   final String imageUrl;
//   final String date;
//   final VoidCallback onFindDoctor;
//   final VoidCallback onClose;

//   const AiResultCard2({
//     super.key,
//     required this.diagnosis,
//     required this.imageUrl,
//     required this.date,
//     required this.onFindDoctor,
//     required this.onClose,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//       contentPadding: const EdgeInsets.all(16),

//       content: SizedBox(
//         width: double.maxFinite,
//         height: 430,
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               /// Image
//               if (imageUrl.isNotEmpty)
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(14),
//                   child: Image.network(
//                     imageUrl,
//                     width: double.infinity,
//                     height: 200,
//                     fit: BoxFit.cover,

//                     loadingBuilder: (context, child, progress) {
//                       if (progress == null) return child;

//                       return const SizedBox(
//                         height: 200,
//                         child: Center(child: CircularProgressIndicator()),
//                       );
//                     },

//                     errorBuilder: (_, __, ___) => Container(
//                       height: 200,
//                       color: const Color(0xffEEF4FF),
//                       child: const Icon(
//                         Icons.image_not_supported,
//                         color: Color(0xff94A3B8),
//                         size: 40,
//                       ),
//                     ),
//                   ),
//                 ),

//               const SizedBox(height: 14),

//               /// Title
//               const Text(
//                 "AI Diagnosis",
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                   color: Color(0xff1E293B),
//                 ),
//               ),

//               const SizedBox(height: 8),

//               /// Diagnosis Text
//               Text(
//                 diagnosis,
//                 style: const TextStyle(
//                   fontSize: 14,
//                   color: Color(0xff475569),
//                   height: 1.6,
//                 ),
//               ),

//               const SizedBox(height: 12),

//               /// Warning Box (من الكارد القديمة)
//               Container(
//                 padding: const EdgeInsets.all(10),
//                 decoration: BoxDecoration(
//                   color: Colors.orange.shade50,
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: const Row(
//                   children: [
//                     Icon(Icons.warning_amber, color: Colors.orange),
//                     SizedBox(width: 8),
//                     Expanded(
//                       child: Text(
//                         "This result is AI-based and not a final medical diagnosis.",
//                         style: TextStyle(fontSize: 12),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 10),

//               /// Date
//               Text(
//                 date,
//                 style: const TextStyle(fontSize: 12, color: Color(0xff94A3B8)),
//               ),
//             ],
//           ),
//         ),
//       ),

//       actions: [
//         TextButton(onPressed: onClose, child: const Text("Close")),

//         ElevatedButton(
//           onPressed: onFindDoctor,
//           child: const Text("Find Doctor"),
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';

class AiResultCard2 extends StatelessWidget {
  final String diagnosis;
  final String imageUrl;
  final String date;
  final VoidCallback onDelete;
  final VoidCallback onClose;

  const AiResultCard2({
    super.key,
    required this.diagnosis,
    required this.imageUrl,
    required this.date,
    required this.onDelete,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      contentPadding: const EdgeInsets.all(16),

      content: SizedBox(
        width: double.maxFinite,
        height: 430,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              /// Image
              if (imageUrl.isNotEmpty)
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.network(
                    imageUrl,
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return const SizedBox(
                        height: 200,
                        child: Center(child: CircularProgressIndicator()),
                      );
                    },
                    errorBuilder: (_, __, ___) => Container(
                      height: 200,
                      color: const Color(0xffEEF4FF),
                      child: const Icon(
                        Icons.image_not_supported,
                        color: Color(0xff94A3B8),
                        size: 40,
                      ),
                    ),
                  ),
                ),

              const SizedBox(height: 14),

              /// Title
              const Text(
                "AI Diagnosis",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff1E293B),
                ),
              ),

              const SizedBox(height: 8),

              /// Diagnosis
              Text(
                diagnosis,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xff475569),
                  height: 1.6,
                ),
              ),

              const SizedBox(height: 12),

              /// Warning
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.warning_amber, color: Colors.orange),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        "This result is AI-based and not a final medical diagnosis.",
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              /// Date
              Text(
                date,
                style: const TextStyle(fontSize: 12, color: Color(0xff94A3B8)),
              ),
            ],
          ),
        ),
      ),

      actions: [
        TextButton(onPressed: onClose, child: const Text("Close")),

        TextButton(
          onPressed: onDelete,
          child: const Text("Delete", style: TextStyle(color: Colors.red)),
        ),
      ],
    );
  }
}
