import 'package:caremate/controller/onboarding_controller.dart';
import 'package:caremate/core/constant/color.dart';
import 'package:caremate/data/datasource/static/static.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:lottie/lottie.dart';

class CustomSliderOnboarding extends GetView<OnBoardingControllerimp> {
  const CustomSliderOnboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: controller.pagecontroller,
      onPageChanged: (value) {
        controller.onpagechanged(value);
      },
      itemCount: onboardinglist.length,
      itemBuilder: (context, i) {
        return Container(
          color: const Color.fromARGB(255, 255, 255, 255),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              /// ------- العنوان -------
              Text(
                onboardinglist[i].title!,
                style: TextStyle(fontSize: 27),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              /// ------- الأنيميشن -------
              Expanded(
                flex: 4,
                child: Lottie.asset(
                  onboardinglist[i].image!,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 20),

              /// ------- النص السفلي -------
              Expanded(
                flex: 2,
                child: Center(
                  child: Text(
                    onboardinglist[i].body!,
                    style: Theme.of(context).textTheme.bodyLarge,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
