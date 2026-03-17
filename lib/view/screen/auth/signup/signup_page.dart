import 'package:caremate/controller/signup_controller.dart';
import 'package:caremate/core/constant/color.dart';
import 'package:caremate/view/widgets/auth/custom_DropdownButton.dart';
import 'package:caremate/view/widgets/auth/custom_button.dart';
import 'package:caremate/view/widgets/auth/custom_sub_title.dart';
import 'package:caremate/view/widgets/auth/custom_text_field.dart';
import 'package:caremate/view/widgets/auth/custom_title.dart';
import 'package:caremate/view/widgets/auth/date_of_birth_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUp extends StatelessWidget {
  SignUp({super.key});

  final controller = Get.put(SignUpController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1E88E5), Color(0xFF64B5F6)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Header
                    const Center(
                      child: Column(
                        children: [
                          Icon(
                            Icons.person,
                            size: 55,
                            color: Color(0xFF1E88E5),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "Create Account",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Fill the information below",
                            style: TextStyle(fontSize: 14, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    /// Personal Info Section
                    sectionTitle("Personal Information"),

                    const SizedBox(height: 15),

                    CustomTextField(
                      title: "Full Name",
                      icon: Icons.person_outline,
                      controller: controller.fullName,
                    ),

                    const SizedBox(height: 15),

                    Obx(
                      () => CustomDropdownbutton(
                        label: "Gender",
                        value: controller.gender.value,
                        onChanged: (val) => controller.gender.value = val!,
                        items: const ["Male", "Female"],
                      ),
                    ),

                    const SizedBox(height: 15),

                    const DateOfBirthField(),

                    const SizedBox(height: 25),

                    /// Contact Info
                    sectionTitle("Contact Information"),

                    const SizedBox(height: 15),

                    CustomTextField(
                      title: "Email",
                      icon: Icons.email_outlined,
                      controller: controller.email,
                    ),

                    const SizedBox(height: 15),

                    CustomTextField(
                      title: "Phone",
                      icon: Icons.phone_outlined,
                      controller: controller.phone,
                    ),

                    const SizedBox(height: 25),

                    /// Security
                    sectionTitle("Security"),

                    const SizedBox(height: 15),

                    CustomTextField(
                      title: "Password",
                      icon: Icons.lock_outline,
                      controller: controller.password,
                    ),

                    const SizedBox(height: 15),

                    CustomTextField(
                      title: "Confirm Password",
                      icon: Icons.lock_outline,
                      controller: controller.confirmPassword,
                    ),

                    const SizedBox(height: 35),

                    /// Create Account Button
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1E88E5),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 8,
                        ),
                        onPressed: () {
                          controller.signUp();
                        },
                        child: const Text(
                          "Create Account",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// Login Link
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Already have an account?",
                          style: TextStyle(fontSize: 15),
                        ),
                        TextButton(
                          onPressed: controller.goTologin,
                          child: const Text(
                            "Sign in",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1E88E5),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Widget sectionTitle(String title) {
  return Text(
    title,
    style: const TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.bold,
      color: Color(0xFF1E88E5),
    ),
  );
}
