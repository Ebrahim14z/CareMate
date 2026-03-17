import 'package:caremate/controller/onboarding_controller.dart';
import 'package:caremate/core/constant/color.dart';
import 'package:caremate/data/datasource/static/static.dart';

import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class CustomDotControllerOnboarding extends StatelessWidget {
  const CustomDotControllerOnboarding({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnBoardingControllerimp>(
      builder: (controller) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ...List.generate(onboardinglist.length, (index) {
              return AnimatedContainer(
                margin: EdgeInsets.all(5),
                alignment: Alignment.center,
                width: controller.currentpage == index ? 20 : 5,
                height: 6,
                color: Colors.blue,
                duration: Duration(microseconds: 5),
              );
            }),
          ],
        );
      },
    );
  }
}
