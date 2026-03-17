import 'package:caremate/controller/onboarding_controller.dart';
import 'package:caremate/view/widgets/onboarding/customButton.dart';
import 'package:caremate/view/widgets/onboarding/customDotcontroller.dart';
import 'package:caremate/view/widgets/onboarding/customSlider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/instance_manager.dart';
import 'package:get/utils.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(OnBoardingControllerimp());
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Container(
                color: const Color.fromARGB(255, 255, 255, 255),
                child: CustomSliderOnboarding(),
              ),
            ),
            Container(
              height: 200,
              width: 500,
              color: Colors.white,
              child: Column(
                children: [
                  CustomDotControllerOnboarding(),
                  CustomButtonOnboarding(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
