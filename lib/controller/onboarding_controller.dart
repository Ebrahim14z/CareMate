import 'package:caremate/core/services/services.dart';
import 'package:caremate/data/datasource/static/static.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class OnboardingController extends GetxController {
  next();

  onpagechanged(int index);
}

class OnBoardingControllerimp extends OnboardingController {
  int currentpage = 0;
  late PageController pagecontroller;
  MyServices myservices = Get.find();
  @override
  next() {
    currentpage++;

    if (currentpage > onboardinglist.length - 1) {
      myservices.sharedpreferance.setString("onboarding", "true");
      Get.offAllNamed("/login");
    } else {
      pagecontroller.animateToPage(
        currentpage,
        duration: Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  onpagechanged(int index) {
    currentpage = index;
    update();
  }

  @override
  void onInit() {
    pagecontroller = PageController();
    super.onInit();
  }
}
