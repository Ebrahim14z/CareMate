import 'package:caremate/controller/onboarding_controller.dart';
import 'package:caremate/core/constant/color.dart';

import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class CustomButtonOnboarding extends GetView<OnBoardingControllerimp> {
  const CustomButtonOnboarding({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(50)),
      margin: EdgeInsets.only(top: 40),
      height: 50,
      child: MaterialButton(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10),
        ),
        color: Colors.blue,
        padding: EdgeInsets.symmetric(horizontal: 100, vertical: 0),

        onPressed: () {
          controller.next();
        },
        child: Text(
          "Continue",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        textColor: Colors.white,
      ),
    );
  }
}
