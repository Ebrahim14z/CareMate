import 'package:flutter/material.dart';

class LabTestsPage extends StatelessWidget {
  const LabTestsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Lab Tests")),
      body: const Center(child: Text("User Lab Tests Here")),
    );
  }
}
