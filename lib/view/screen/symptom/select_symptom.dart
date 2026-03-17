import 'package:caremate/controller/symptom_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Step2SelectSymptoms extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final SymptomsController controller = Get.find();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Step 2 of 3 — Select Symptoms",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Which symptoms are you experiencing?",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 15),

            // Search Bar
            TextField(
              onChanged: controller.filterSymptoms,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: "Search symptoms...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            SizedBox(height: 20),

            // SYMPTOMS LIST
            Expanded(
              child: Obx(() {
                final symptoms = controller.filteredSymptoms;

                return ListView.builder(
                  itemCount: symptoms.length,
                  itemBuilder: (context, index) {
                    final symptom = symptoms[index];
                    final isSelected = controller.selectedSymptoms.contains(
                      symptom,
                    );

                    return GestureDetector(
                      onTap: () => controller.toggleSymptom(symptom),
                      child: Card(
                        color: isSelected ? Color(0xff4fa5d6) : Colors.white,
                        child: Padding(
                          padding: EdgeInsets.all(15),
                          child: Text(
                            symptom,
                            style: TextStyle(
                              fontSize: 16,
                              color: isSelected ? Colors.white : Colors.black87,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              }),
            ),

            // CONTINUE BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (controller.selectedSymptoms.isEmpty) {
                    Get.snackbar("Error", "Please choose at least 1 symptom.");
                    return;
                  }
                  // Go to Step 3
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff4fa5d6),
                  padding: EdgeInsets.all(15),
                ),
                child: Text("Continue", style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
