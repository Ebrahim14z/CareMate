import 'package:caremate/controller/signup_controller.dart';
import 'package:caremate/controller/verfied_code_controller.dart';
import 'package:caremate/core/constant/color.dart';
import 'package:caremate/view/widgets/auth/custom_DropdownButton.dart';
import 'package:caremate/view/widgets/auth/custom_button.dart';
import 'package:caremate/view/widgets/auth/custom_sub_title.dart';
import 'package:caremate/view/widgets/auth/custom_text_field.dart';
import 'package:caremate/view/widgets/auth/custom_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';

class VerifiedCode extends StatelessWidget {
  VerifiedCode({super.key});
  VerifidCodeControllerImp controller = Get.put(VerifidCodeControllerImp());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue, Color(0xFFFFFFFF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: ListView(
          children: [
            const SizedBox(height: 50),
            CustomTitle(title: "Verified Code"),
            const SizedBox(height: 10),
            CustomSubTitle(sub_title: "Please Enter code sended"),
            const SizedBox(height: 30),

            OtpTextField(
              numberOfFields: 5,
              borderColor: Color(0xFF512DA8),
              //set to true to show as box or false to show as dash
              showFieldAsBox: true,
              //runs when a code is typed in
              onCodeChanged: (String code) {
                //handle validation or checks here
              },
              //runs when every textfield is filled
              onSubmit: (String verificationCode) {
                controller.goToResetPassword();
              }, // end onSubmit
            ),
          ],
        ),
      ),
    );
  }
}
