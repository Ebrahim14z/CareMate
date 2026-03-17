import 'package:caremate/controller/reset_password_controller.dart';
import 'package:caremate/controller/signup_controller.dart';
import 'package:caremate/core/constant/color.dart';
import 'package:caremate/view/widgets/auth/custom_DropdownButton.dart';
import 'package:caremate/view/widgets/auth/custom_button.dart';
import 'package:caremate/view/widgets/auth/custom_sub_title.dart';
import 'package:caremate/view/widgets/auth/custom_text_field.dart';
import 'package:caremate/view/widgets/auth/custom_title.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// class Resetpassword extends StatelessWidget {
//   Resetpassword({super.key});
//   ResetPasswordControllerImp controller = Get.put(ResetPasswordControllerImp());
//   @override
//   Widget build(BuildContext context) {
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
//             const SizedBox(height: 50),
//             CustomTitle(title: "New Password"),
//             const SizedBox(height: 10),
//             CustomSubTitle(sub_title: "Enter New Password"),

//             SizedBox(height: 40),
//             CustomTextField(title: "Password", icon: Icons.lock),
//             SizedBox(height: 25),
//             CustomTextField(title: "Confirm Password", icon: Icons.lock),
//             SizedBox(height: 20),
//             CustomButton_auth(
//               title: "Save",
//               onPressed: () {
//                 controller.goToSuccess();
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
class Resetpassword extends StatelessWidget {
  Resetpassword({super.key});

  final ResetPasswordController controller = Get.put(ResetPasswordController());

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
            CustomTitle(title: "New Password"),
            const SizedBox(height: 10),
            CustomSubTitle(sub_title: "Enter New Password"),

            SizedBox(height: 40),

            /// ✅ اربط الكنترولر
            CustomTextField(
              title: "Password",
              icon: Icons.lock,
              controller: controller.password,
            ),

            SizedBox(height: 25),

            CustomTextField(
              title: "Confirm Password",
              icon: Icons.lock,
              controller: controller.confirmPassword,
            ),

            SizedBox(height: 20),

            /// ✅ استدعي savePassword بدل goToSuccess
            Obx(
              () => CustomButton_auth(
                title: controller.isLoading.value ? "Saving..." : "Save",
                onPressed: controller.isLoading.value
                    ? () {}
                    : () => controller.savePassword(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
