import 'package:caremate/controller/success_reset_pass_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Succesresetpassword extends StatelessWidget {
  const Succesresetpassword({super.key});

  @override
  Widget build(BuildContext context) {
    SuccesresetpasswordcontrollerImp controller = Get.put(
      SuccesresetpasswordcontrollerImp(),
    );
    return Scaffold(
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 25),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFEFF6FF), Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ---- SUCCESS ICON ----
            Container(
              height: 120,
              width: 120,
              decoration: BoxDecoration(
                color: Colors.blue.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check_rounded,
                size: 70,
                color: Colors.blue.shade700,
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Your Password has been reset",
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),

            const SizedBox(height: 5),

            const Text(
              "Successfully",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 0, 97, 204),
              ),
            ),

            const SizedBox(height: 40),

            GestureDetector(
              onTap: () {
                controller.goTologin();
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 0, 94, 204),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Center(
                  child: Text(
                    "Continue",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
