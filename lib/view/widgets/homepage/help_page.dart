import 'package:flutter/material.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Help Center")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionTitle("AI Features"),
          _helpItem(
            "How does AI Symptom Checker work?",
            "The AI analyzes the symptoms you describe and provides general medical suggestions. It does not replace a doctor.",
          ),
          _helpItem(
            "Is AI a replacement for doctors?",
            "No. The AI provides guidance only and should not replace professional medical advice.",
          ),
          _helpItem(
            "Is my data secure?",
            "Yes. Your medical data is encrypted and securely stored.",
          ),

          const SizedBox(height: 20),

          _sectionTitle("Medicine Reminders"),
          _helpItem(
            "How to add a medicine reminder?",
            "Go to Reminders, tap + button, enter medicine name and time, then save.",
          ),
          _helpItem(
            "Why am I not receiving notifications?",
            "Make sure notifications are enabled in app settings and phone permissions.",
          ),

          const SizedBox(height: 20),

          _sectionTitle("Account & Profile"),
          _helpItem(
            "How to change my password?",
            "Go to Profile > Settings > Change Password.",
          ),
          _helpItem(
            "How to delete my account?",
            "Please contact support to request account deletion.",
          ),

          const SizedBox(height: 20),

          _sectionTitle("Medical Services"),
          _helpItem(
            "How to upload a medical report?",
            "Go to My Reports and tap Upload Report.",
          ),
          _helpItem(
            "How to connect with a hospital?",
            "Open Connected Hospitals and choose your hospital from the list.",
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
        ),
      ),
    );
  }

  Widget _helpItem(String question, String answer) {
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
