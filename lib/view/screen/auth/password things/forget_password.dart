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

//             const Center(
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

//             // ================= EMAIL FIELD =================
//             CustomTextField(
//               title: "Email",
//               icon: Icons.email,
//               controller: controller.emailController,
//             ),

//             const SizedBox(height: 40),

//             // ================= BUTTON =================
//             Obx(
//               () => CustomButton_auth(
//                 title: controller.isLoading.value
//                     ? "Sending..."
//                     : "Send reset link",
//                 onPressed: controller.isLoading.value
//                     ? () {}
//                     : () {
//                         final text = controller.emailController.text.trim();

//                         if (text.isEmpty) {
//                           Get.snackbar(
//                             "Error",
//                             "Enter your email",
//                             snackPosition: SnackPosition.BOTTOM,
//                           );
//                           return;
//                         }

//                         if (!GetUtils.isEmail(text)) {
//                           Get.snackbar(
//                             "Error",
//                             "Enter valid email",
//                             snackPosition: SnackPosition.BOTTOM,
//                           );
//                           return;
//                         }

//                         controller.sendOtp();
//                       },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:caremate/controller/forget_password_controller.dart';

class ForgetPassword extends StatelessWidget {
  ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ForgetPasswordController());

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF2196F3), Color(0xFF64B5F6)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // ── Top blue section ──
              Expanded(
                flex: 5,
                child: Stack(
                  children: [
                    // Decorative circles
                    Positioned(
                      top: -20,
                      right: -20,
                      child: Container(
                        width: 140,
                        height: 140,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.07),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 40,
                      left: -50,
                      child: Container(
                        width: 160,
                        height: 160,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.05),
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Back button
                          GestureDetector(
                            onTap: () => Get.back(),
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.3),
                                  width: 1,
                                ),
                              ),
                              child: const Icon(
                                Icons.arrow_back_ios_new_rounded,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                          ),

                          const Spacer(),

                          // Icon
                          Center(
                            child: Container(
                              width: 70,
                              height: 70,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(22),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.3),
                                  width: 1,
                                ),
                              ),
                              child: const Icon(
                                Icons.lock_reset_rounded,
                                color: Colors.white,
                                size: 32,
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),

                          const Center(
                            child: Text(
                              'Forgot Password?',
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                letterSpacing: -0.3,
                              ),
                            ),
                          ),

                          const SizedBox(height: 8),

                          Center(
                            child: Text(
                              'Enter your email to receive\na password reset link',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14,
                                color: const Color.fromARGB(
                                  255,
                                  29,
                                  28,
                                  28,
                                ).withOpacity(0.75),
                                height: 1.5,
                              ),
                            ),
                          ),

                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // ── White card section ──
              Expanded(
                flex: 4,
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(32),
                      topRight: Radius.circular(32),
                    ),
                  ),
                  padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Email label
                      Text(
                        'Email Address',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Colors.black.withOpacity(0.4),
                          letterSpacing: 0.8,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // Email field
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFF2F4F8),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: TextField(
                          controller: controller.emailController,
                          keyboardType: TextInputType.emailAddress,
                          style: const TextStyle(
                            color: Color(0xFF1A1A2E),
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                          decoration: InputDecoration(
                            hintText: 'you@example.com',
                            hintStyle: TextStyle(
                              color: Colors.black.withOpacity(0.25),
                              fontSize: 14,
                            ),
                            prefixIcon: Icon(
                              Icons.email_outlined,
                              color: const Color(0xFF2196F3).withOpacity(0.7),
                              size: 20,
                            ),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 16,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Send button
                      Obx(
                        () => GestureDetector(
                          onTap: controller.isLoading.value
                              ? null
                              : () {
                                  final text = controller.emailController.text
                                      .trim();
                                  if (text.isEmpty) {
                                    _showSnack('Please enter your email');
                                    return;
                                  }
                                  if (!GetUtils.isEmail(text)) {
                                    _showSnack('Enter a valid email address');
                                    return;
                                  }
                                  controller.sendOtp();
                                },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            width: double.infinity,
                            height: 56,
                            decoration: BoxDecoration(
                              gradient: controller.isLoading.value
                                  ? null
                                  : const LinearGradient(
                                      colors: [
                                        Color(0xFF1E88E5),
                                        Color(0xFF42A5F5),
                                      ],
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                    ),
                              color: controller.isLoading.value
                                  ? const Color(0xFFEEEEF8)
                                  : null,
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: controller.isLoading.value
                                  ? []
                                  : [
                                      BoxShadow(
                                        color: const Color(
                                          0xFF2196F3,
                                        ).withOpacity(0.4),
                                        blurRadius: 20,
                                        offset: const Offset(0, 8),
                                      ),
                                    ],
                            ),
                            child: Center(
                              child: controller.isLoading.value
                                  ? const SizedBox(
                                      width: 22,
                                      height: 22,
                                      child: CircularProgressIndicator(
                                        color: Color(0xFF2196F3),
                                        strokeWidth: 2.5,
                                      ),
                                    )
                                  : const Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.send_rounded,
                                          color: Colors.white,
                                          size: 18,
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          'Send Reset Link',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: 0.2,
                                          ),
                                        ),
                                      ],
                                    ),
                            ),
                          ),
                        ),
                      ),

                      const Spacer(),

                      // Back to login
                      Center(
                        child: GestureDetector(
                          onTap: () => Get.back(),
                          child: RichText(
                            text: TextSpan(
                              text: 'Remember your password? ',
                              style: TextStyle(
                                color: Colors.black.withOpacity(0.4),
                                fontSize: 13,
                              ),
                              children: const [
                                TextSpan(
                                  text: 'Sign In',
                                  style: TextStyle(
                                    color: Color(0xFF2196F3),
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSnack(String message) {
    Get.snackbar(
      'Error',
      message,
      backgroundColor: const Color(0xFFE57373),
      colorText: Colors.white,
      borderRadius: 16,
      margin: const EdgeInsets.all(16),
      snackPosition: SnackPosition.TOP,
    );
  }
}
