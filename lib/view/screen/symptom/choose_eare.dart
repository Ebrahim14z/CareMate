import 'package:caremate/controller/symptom_controller.dart';
import 'package:caremate/view/screen/symptom/select_symptom.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Steponeselectarea extends StatelessWidget {
  const Steponeselectarea({super.key});

  @override
  Widget build(BuildContext context) {
    final SymptomsController controller = Get.put(SymptomsController());
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Step 1 of 3 — Select Area",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            const Text(
              "Which part of your body is affected?",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 15,
                  childAspectRatio: 1.1,
                ),
                itemCount: controller.bodyParts.length,
                itemBuilder: (context, index) {
                  final item = controller.bodyParts[index];
                  // final isSelected =
                  //     controller.selectedArea.value == item["name"];
                  return InkWell(
                    onTap: () {
                      controller.chooseArea(item["name"]);
                      Get.to(Step2SelectSymptoms());
                    },
                    child: Card(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            item["icon"],
                            size: 40,
                            // color: isSelected ? Colors.white : Colors.black87,
                          ),
                          SizedBox(height: 10),
                          Text(
                            item["name"],
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              // color: isSelected ? Colors.white : Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
