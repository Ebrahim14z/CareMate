import 'package:caremate/controller/language_controller.dart';
import 'package:caremate/view/widgets/language/language_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LanguagePage extends StatelessWidget {
  LanguagePage({super.key});
  final controller = Get.put(LanguageController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF2196F3), Color(0xFF64B5F6)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 80),

            const Text(
              "Choose Language",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 6),
            Text(
              "You can change it later from settings",
              style: TextStyle(
                fontSize: 14,
                color: Colors.white.withOpacity(0.85),
              ),
            ),

            const SizedBox(height: 40),

            /// English
            LanguageCard(
              flag: "🇺🇸",
              title: "English",
              subtitle: "Continue in English",
              onTap: () {
                controller.goToOnboarding();
              },
            ),

            const SizedBox(height: 16),

            /// Arabic
            LanguageCard(
              flag: "🇪🇬",
              title: "العربية",
              subtitle: "المتابعة باللغة العربية",
              onTap: () {
                controller.goToOnboarding();
              },
            ),
          ],
        ),
      ),
    );
  }
}
