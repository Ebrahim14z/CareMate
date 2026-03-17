import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AiResultCard2 extends StatelessWidget {
  final String diagnosis;
  final VoidCallback onFindDoctor;
  final VoidCallback onClose;

  const AiResultCard2({
    super.key,
    required this.diagnosis,
    required this.onFindDoctor,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// header
            Row(
              children: [
                const Icon(Icons.health_and_safety, color: Colors.green),
                const SizedBox(width: 8),
                const Text(
                  "AI Diagnosis",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const Spacer(),

                /// ❌ close button
                IconButton(onPressed: onClose, icon: const Icon(Icons.close)),
              ],
            ),

            const SizedBox(height: 12),

            /// diagnosis text
            Container(
              constraints: const BoxConstraints(maxHeight: 150),
              child: SingleChildScrollView(
                child: Text(
                  diagnosis,
                  style: const TextStyle(fontSize: 15, height: 1.5),
                ),
              ),
            ),

            const SizedBox(height: 12),

            /// warning
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.warning_amber, color: Colors.orange),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "This result is AI-based and not a final medical diagnosis.",
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            /// button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onFindDoctor,
                child: const Text("Find Doctor"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
