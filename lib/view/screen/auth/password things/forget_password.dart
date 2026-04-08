// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:caremate/view/widgets/auth/custom_button.dart';
// import 'package:caremate/view/widgets/auth/custom_text_field.dart';
// import 'package:caremate/controller/forget_password_controller.dart';

// class ForgetPassword extends StatelessWidget {
//   ForgetPassword({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(ForgetPasswordController());

//     return Scaffold(
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Colors.blue, Color(0xFFFFFFFF)],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//         ),
//         padding: const EdgeInsets.symmetric(horizontal: 20),
//         child: ListView(
//           children: [
//             const SizedBox(height: 70),

//             Center(
//               child: Text(
//                 "Forget your password?\nQuickly reset your password",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black,
//                 ),
//               ),
//             ),

//             const SizedBox(height: 60),

//             // -----------------------------
//             //   BUTTONS (Email / Phone)
//             // -----------------------------
//             Obx(
//               () => Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   ChoiceChip(
//                     label: Text("Email"),
//                     selected: controller.useEmail.value,
//                     onSelected: (v) => controller.selectEmail(),
//                   ),
//                   ChoiceChip(
//                     label: Text("Phone"),
//                     selected: !controller.useEmail.value,
//                     onSelected: (v) => controller.selectPhone(),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 30),

//             // -----------------------------
//             //   TEXT FIELD (changes by selection)
//             // -----------------------------
//             Obx(
//               () => controller.useEmail.value
//                   ? CustomTextField(
//                       title: "Email",
//                       icon: Icons.email,
//                       controller: controller.contact,
//                     )
//                   : CustomTextField(
//                       title: "Phone number",
//                       icon: Icons.phone,
//                       controller: controller.contact,
//                     ),
//             ),

//             const SizedBox(height: 40),

//             CustomButton_auth(
//               title: controller.isLoading.value ? "Sending..." : "Send code",
//               onPressed: controller.isLoading.value
//                   ? () {}
//                   : () => controller.sendCode(),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:caremate/view/widgets/auth/custom_button.dart';
import 'package:caremate/view/widgets/auth/custom_text_field.dart';
import 'package:caremate/controller/forget_password_controller.dart';

class ForgetPassword extends StatelessWidget {
  ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ForgetPasswordController());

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
            const SizedBox(height: 70),

            const Center(
              child: Text(
                "Forget your password?\nQuickly reset your password",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),

            const SizedBox(height: 60),

            // ================= EMAIL FIELD =================
            CustomTextField(
              title: "Email",
              icon: Icons.email,
              controller: controller.emailController,
            ),

            const SizedBox(height: 40),

            // ================= BUTTON =================
            Obx(
              () => CustomButton_auth(
                title: controller.isLoading.value
                    ? "Sending..."
                    : "Send reset link",
                onPressed: controller.isLoading.value
                    ? () {}
                    : () {
                        final text = controller.emailController.text.trim();

                        if (text.isEmpty) {
                          Get.snackbar(
                            "Error",
                            "Enter your email",
                            snackPosition: SnackPosition.BOTTOM,
                          );
                          return;
                        }

                        if (!GetUtils.isEmail(text)) {
                          Get.snackbar(
                            "Error",
                            "Enter valid email",
                            snackPosition: SnackPosition.BOTTOM,
                          );
                          return;
                        }

                        controller.sendOtp();
                        controller.goToVerfyotp();
                      },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
