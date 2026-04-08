import 'package:flutter/material.dart';

class TermsPage extends StatelessWidget {
  const TermsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      appBar: AppBar(
        title: const Text("Terms & Conditions"),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionCard(
              child: const Text(
                "Effective Date: January 2026",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ),
            ),

            const SizedBox(height: 20),

            _buildSection(
              title: "1. Acceptance of Terms",
              content:
                  "By accessing and using this application, you agree to comply with and be bound by these Terms and Conditions. If you do not agree, please do not use the app.",
            ),

            _buildSection(
              title: "2. Medical Disclaimer",
              content:
                  "This application provides general health guidance and AI-based suggestions for informational purposes only. It does not provide medical diagnosis or treatment. Always consult a qualified healthcare professional.",
            ),

            _buildSection(
              title: "3. User Responsibilities",
              content:
                  "You are responsible for providing accurate information within the app. You agree not to misuse the platform, attempt unauthorized access, or use the app for unlawful purposes.",
            ),

            _buildSection(
              title: "4. Limitation of Liability",
              content:
                  "The app developers shall not be held liable for any direct, indirect, incidental, or consequential damages arising from the use of this application.",
            ),

            _buildSection(
              title: "5. Data Usage",
              content:
                  "Your use of the application is also governed by our Privacy Policy. Please review it to understand how we collect and use data.",
            ),

            _buildSection(
              title: "6. Account Termination",
              content:
                  "We reserve the right to suspend or terminate accounts that violate these terms or misuse the platform.",
            ),

            _buildSection(
              title: "7. Changes to Terms",
              content:
                  "We may update these Terms and Conditions from time to time. Continued use of the app after changes implies acceptance of the revised terms.",
            ),

            const SizedBox(height: 30),

            Center(
              child: Text(
                "© 2026 CareMate. All rights reserved.",
                style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required String content}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: _sectionCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              content,
              style: const TextStyle(
                fontSize: 14,
                height: 1.6,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}
