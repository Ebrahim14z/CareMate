import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

abstract class Succesresetpasswordcontroller extends GetxController {
  goTologin();
}

class SuccesresetpasswordcontrollerImp extends Succesresetpasswordcontroller {
  @override
  goTologin() {
    Get.toNamed("/login");
  }
}
