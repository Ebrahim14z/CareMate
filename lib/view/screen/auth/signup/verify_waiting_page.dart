// // import 'package:app_links/app_links.dart';
// // import 'package:flutter/material.dart';
// // import 'package:flutter/widgets.dart';
// // import 'package:get/get.dart';
// // import 'package:get/get_core/src/get_main.dart';
// // import 'package:supabase_flutter/supabase_flutter.dart';

// // class VerifyWaitingScreen extends StatefulWidget {
// //   const VerifyWaitingScreen({super.key});

// //   @override
// //   State<VerifyWaitingScreen> createState() => _VerifyWaitingScreenState();
// // }

// // class _VerifyWaitingScreenState extends State<VerifyWaitingScreen> {
// //   final AppLinks _appLinks = AppLinks();
// //   final supabase = Supabase.instance.client;
// //   @override
// //   void initState() {
// //     super.initState();

// //     _appLinks.uriLinkStream.listen((uri) async {
// //       if (uri != null) {
// //         final session = supabase.auth.currentSession;

// //         if (session != null) {
// //           /// نروح شاشة اكمال البروفايل
// //           Get.offAllNamed("/complete-profile", arguments: Get.arguments);
// //         }
// //       }
// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: Center(child: Text("Verify your email and come back")),
// //     );
// //   }
// // }

// import 'package:caremate/controller/verify_waiting_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class VerifyWaitingPage extends StatelessWidget {
//   VerifyWaitingPage({super.key});

//   final controller = Get.put(VerifyWaitingController());

//   @override
//   Widget build(BuildContext context) {
//     final args = Get.arguments ?? {};

//     return Scaffold(
//       body: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 20),
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Colors.blue, Colors.white],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//         ),
//         child: Center(
//           child: ListView(
//             shrinkWrap: true,
//             children: [
//               const Icon(
//                 Icons.mark_email_unread,
//                 size: 120,
//                 color: Colors.blue,
//               ),

//               const SizedBox(height: 20),

//               const Text(
//                 "Verify your email",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
//               ),

//               const SizedBox(height: 10),

//               Text(
//                 "We sent a verification link to\n${args["email"] ?? ""}",
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(fontSize: 16),
//               ),

//               const SizedBox(height: 40),

//               /// زرار التأكيد
//               ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   padding: const EdgeInsets.symmetric(vertical: 15),
//                 ),
//                 onPressed: () {
//                   controller.checkVerified();
//                 },
//                 child: const Text("I verified my email"),
//               ),

//               const SizedBox(height: 15),

//               /// resend
//               TextButton(
//                 onPressed: () {
//                   controller.resendEmail();
//                 },
//                 child: const Text("Resend email"),
//               ),

//               const SizedBox(height: 20),

//               /// loading
//               Obx(() {
//                 if (controller.isLoading.value) {
//                   return const Center(child: CircularProgressIndicator());
//                 }
//                 return const SizedBox();
//               }),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
