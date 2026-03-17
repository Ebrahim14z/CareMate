// // import 'package:get/get.dart';
// // import 'package:get/get_state_manager/src/simple/get_controllers.dart';
// // import 'package:supabase_flutter/supabase_flutter.dart';

// // class CompleteProfileController extends GetxController {
// //   final supabase = Supabase.instance.client;
// //   Future<void> insertPatient(Map data) async {
// //     try {
// //       await supabase.from('patients').insert({
// //         "user_id": supabase.auth.currentUser!.id,
// //         "full_name": data["full_name"],
// //         "phone": data["phone"],
// //         "gender": data["gender"],
// //         "age": data["age"],
// //       });

// //       Get.offAllNamed("/home");
// //     } catch (e) {
// //       Get.snackbar("Error", e.toString());
// //     }
// //   }
// // }
// import 'package:get/get.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class VerifyWaitingController extends GetxController {
//   final supabase = Supabase.instance.client;
//   var isLoading = false.obs;

//   Future<void> checkVerified() async {
//     final email = Get.arguments["email"];
//     final password = Get.arguments["password"];

//     try {
//       isLoading.value = true;

//       /// نحاول login
//       final res = await supabase.auth.signInWithPassword(
//         email: email,
//         password: password,
//       );

//       if (res.session != null) {
//         /// verified خلاص
//         Get.offAllNamed("/login");
//       }
//     } catch (e) {
//       Get.snackbar("Not verified", "Please open verification link first");
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   /// resend email
//   Future<void> resendEmail() async {
//     try {
//       final args = Get.arguments;

//       await supabase.auth.resend(type: OtpType.signup, email: args["email"]);

//       Get.snackbar("Success", "Verification email resent");
//     } catch (e) {
//       Get.snackbar("Error", e.toString());
//     }
//   }
// }
