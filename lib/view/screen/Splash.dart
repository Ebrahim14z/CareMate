// import 'package:caremate/core/constant/color.dart';
// import 'package:caremate/core/constant/imageasset.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'dart:async';

// class splash extends StatefulWidget {
//   const splash({super.key});

//   @override
//   State<splash> createState() => _splashState();
// }

// class _splashState extends State<splash> {
//   @override
//   void initState() {
//     super.initState();
//     Timer(Duration(seconds: 3), () {
//       Get.offNamed("onboarding");
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: BoxDecoration(color: Colors.white),
//         height: 1000,
//         width: 700,
//         child: Image.asset(
//           Appimageasset.logo,
//           width: 300,
//           height: 300,
//           fit: BoxFit.contain,
//         ),
//       ),
//     );
//   }
// }

import 'dart:async';
import 'package:caremate/core/constant/imageasset.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:caremate/core/services/services.dart';

class splash extends StatefulWidget {
  const splash({super.key});

  @override
  State<splash> createState() => _splashState();
}

class _splashState extends State<splash> {
  MyServices myServices = Get.find();

  @override
  void initState() {
    super.initState();
    checkUser();
  }

  Future<void> checkUser() async {
    await Future.delayed(const Duration(seconds: 3));

    // هل شاف onboarding قبل كده؟
    String? onboarding = myServices.sharedpreferance.getString("onboarding");

    print("ONBOARDING = $onboarding");

    // أول مرة
    if (onboarding == null) {
      Get.offNamed("/onboarding");
      return;
    }

    // نشوف هل مسجل دخول
    final session = Supabase.instance.client.auth.currentSession;

    print("SESSION = $session");

    if (session != null) {
      Get.offNamed("/homepage");
    } else {
      Get.offNamed("/login");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white,
        width: double.infinity,
        height: double.infinity,
        child: Image.asset(
          Appimageasset.logo,
          width: 300,
          height: 300,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
