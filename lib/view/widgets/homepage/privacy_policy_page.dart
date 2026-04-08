import 'package:flutter/material.dart';

class PrivacyPage extends StatelessWidget {
  const PrivacyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      appBar: AppBar(
        title: const Text("Privacy Policy"),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Effective Date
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
              title: "1. Information We Collect",
              content:
                  "We may collect personal information such as your name, email address, medical reminders, uploaded reports, and support messages. We may also collect basic usage analytics to improve the app experience.",
            ),

            _buildSection(
              title: "2. How We Use Your Information",
              content:
                  "Your information is used to provide medicine reminders, improve AI-based health guidance, respond to support inquiries, and enhance overall app functionality.",
            ),

            _buildSection(
              title: "3. Medical Disclaimer",
              content:
                  "The AI features within this app provide general health-related suggestions and do not replace professional medical advice, diagnosis, or treatment. Always consult a qualified healthcare provider.",
            ),

            _buildSection(
              title: "4. Data Security",
              content:
                  "We implement appropriate technical and organizational measures to protect your personal data, including encrypted databases and secure authentication systems.",
            ),

            _buildSection(
              title: "5. Data Sharing",
              content:
                  "We do not sell, trade, or rent your personal data to third parties. Your data is used strictly for providing and improving our services.",
            ),

            _buildSection(
              title: "6. Account Deletion",
              content:
                  "You may request deletion of your account and associated data at any time by contacting our support team.",
            ),

            _buildSection(
              title: "7. Updates to This Policy",
              content:
                  "We may update this Privacy Policy from time to time. Any changes will be reflected on this page with an updated effective date.",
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

  /// 🔹 Reusable Section Widget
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

  /// 🔹 Styled Card Container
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
