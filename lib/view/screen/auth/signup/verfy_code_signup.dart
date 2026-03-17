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

class VerifiedCodesignup extends StatelessWidget {
  VerifiedCodesignup({super.key});

  final controller = Get.put(VerifidCodeControllerImp());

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
            CustomSubTitle(sub_title: "Please Enter code sent"),
            const SizedBox(height: 30),

            /// ⭐ OTP FIELD
            OtpTextField(
              numberOfFields: 6, // ⭐ خليها 6 (Supabase OTP = 6)
              borderColor: const Color(0xFF512DA8),
              showFieldAsBox: true,

              onSubmit: (verificationCode) {
                controller.verifyOtp(verificationCode);
              },
            ),

            const SizedBox(height: 30),

            /// ⭐ loading indicator
            // Obx(() {
            //   if (controller.isLoading.value) {
            //     return const Center(child: CircularProgressIndicator());
            //   }
            //   return const SizedBox();
            // }),
            const SizedBox(height: 30),

            /// ⭐ Loading Indicator
            Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }
              return const SizedBox();
            }),

            const SizedBox(height: 30),

            /// ⭐ Resend Section
            Obx(() {
              return Column(
                children: [
                  Text(
                    controller.canResend.value
                        ? "Didn't receive the code?"
                        : "Resend available in ${controller.secondsRemaining.value}s",
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: controller.canResend.value
                        ? () {
                            controller.resendOtp();
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: controller.canResend.value
                          ? Colors.blue
                          : Colors.grey,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 5,
                    ),
                    child: const Text(
                      "Resend Code",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}
