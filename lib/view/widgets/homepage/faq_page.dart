import 'package:flutter/material.dart';

class FaqPage extends StatelessWidget {
  const FaqPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("FAQ")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _faqItem(
            "Is the app free?",
            "Yes, the basic features are free to use.",
          ),

          _faqItem(
            "Is my medical data secure?",
            "Yes. All user data is encrypted and securely stored.",
          ),

          _faqItem(
            "Does the AI replace a doctor?",
            "No. The AI provides guidance only and does not replace professional medical advice.",
          ),

          _faqItem(
            "Can I use the app offline?",
            "Some features require internet connection, especially AI services.",
          ),

          _faqItem(
            "How can I delete my account?",
            "Please contact support to request account deletion.",
          ),

          _faqItem(
            "How do I contact support?",
            "Go to Drawer > Contact Us to send us a message.",
          ),
        ],
      ),
    );
  }

  Widget _faqItem(String question, String answer) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ExpansionTile(
        title: Text(question),
        children: [
          Padding(padding: const EdgeInsets.all(16), child: Text(answer)),
        ],
      ),
    );
  }
}
