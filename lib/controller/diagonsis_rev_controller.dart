import 'package:get/get.dart';

// class DiagnosisController extends GetxController {
//   // Placeholder data مؤقتة
//   final doctorName = "Dr. Ahmed Hassan".obs;
//   final doctorSpecialty = "General Physician".obs;
//   final diagnosisDate = "March 15, 2026".obs;
//   final isLoading = false.obs;

//   final diagnosisResult =
//       """
// Based on your submitted lab results and symptoms, the following has been identified:

// 🔹 Primary Findings:
// Mild elevation in white blood cell count suggesting a possible early-stage infection.

// 🔹 Recommended Actions:
// - Rest for 3–5 days
// - Stay well hydrated
// - Take prescribed antibiotics as directed

// 🔹 Follow-up:
// Schedule a follow-up appointment within 7 days if symptoms persist.
//   """
//           .obs;

//   final status = "Reviewed".obs; // Reviewed / Pending
// }
class DiagnosisController extends GetxController {
  final isLoading = false.obs;

  // Placeholder list مؤقتة
  final reviews = <Map<String, dynamic>>[
    {
      "doctorName": "Dr. Ahmed Hassan",
      "specialty": "General Physician",
      "date": "March 15, 2026",
      "status": "Reviewed",
      "diagnosis": """
🔹 Primary Findings:
Mild elevation in white blood cell count suggesting a possible early-stage infection.

🔹 Recommended Actions:
- Rest for 3–5 days
- Stay well hydrated
- Take prescribed antibiotics as directed

🔹 Follow-up:
Schedule a follow-up within 7 days if symptoms persist.
      """,
    },
    {
      "doctorName": "Dr. Sara Mohamed",
      "specialty": "Cardiologist",
      "date": "March 16, 2026",
      "status": "Reviewed",
      "diagnosis": """
🔹 Primary Findings:
ECG results show normal sinus rhythm. No significant abnormalities detected.

🔹 Recommended Actions:
- Reduce caffeine intake
- Light exercise 3x per week
- Monitor blood pressure daily

🔹 Follow-up:
Routine check-up in 30 days.
      """,
    },
    {
      "doctorName": "Dr. Khaled Nour",
      "specialty": "Pulmonologist",
      "date": "March 17, 2026",
      "status": "Pending",
      "diagnosis": "Review still in progress...",
    },
  ].obs;
}
