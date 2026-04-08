// // import 'package:get/get.dart';
// // import 'package:supabase_flutter/supabase_flutter.dart';

// // class AuthListener {
// //   static void start() {
// //     final supabase = Supabase.instance.client;

// //     supabase.auth.onAuthStateChange.listen((data) {
// //       final session = data.session;

// //       if (session != null) {
// //         Get.offAllNamed("/homepage");
// //       }
// //     });
// //   }
// // }
// import 'package:get/get.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class AuthListener {
//   static void start() {
//     Supabase.instance.client.auth.onAuthStateChange.listen((data) async {
//       final session = data.session;

//       if (session != null) {
//         final user = session.user;

//         /// تحقق هل موجود في patients
//         final existing = await Supabase.instance.client
//             .from("patients")
//             .select()
//             .eq("user_id", user.id)
//             .maybeSingle();

//         /// لو مش موجود → اعمل insert
//         if (existing == null) {
//           await Supabase.instance.client.from("patients").insert({
//             "user_id": user.id,
//             "email": user.email,
//           });

//           print("Patient inserted ✅");
//         }

//         /// ⭐ روح للـ home
//         Get.offAllNamed("/home");
//       }
//     });
//   }
// }
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// class AuthListener {
//   static void start() {
//     Supabase.instance.client.auth.onAuthStateChange.listen((data) {
//       final session = data.session;

//       if (session != null) {
//         Get.offAllNamed("/homepage");
//       }
//     });
//   }
// }
class AuthListener {
  static void start() {
    Supabase.instance.client.auth.onAuthStateChange.listen((data) {
      final event = data.event;
      final session = data.session;

      // تجاهل password recovery
      if (event == AuthChangeEvent.passwordRecovery) {
        return;
      }

      if (event == AuthChangeEvent.signedIn && session != null) {
        Get.offAllNamed("/homepage");
      }
    });
  }
}
