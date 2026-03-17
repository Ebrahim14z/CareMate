import 'package:flutter/material.dart';

class PillHeader extends StatelessWidget {
  const PillHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        const Text(
          "Pill Reminder",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        CircleAvatar(
          radius: 50,
          backgroundColor: Colors.blue.shade100,
          child: const Icon(Icons.medication, size: 50, color: Colors.blue),
        ),
        const SizedBox(height: 20),
        const Text("Today Pills", style: TextStyle(fontSize: 16)),
      ],
    );
  }
}
