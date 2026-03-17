import 'package:caremate/controller/lab_controller.dart';
import 'package:caremate/controller/onboarding_controller.dart';
import 'package:caremate/core/constant/color.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';

class FirstCard extends StatelessWidget {
  FirstCard({super.key});
  final controller = Get.put(LabTestController());

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(15),
      elevation: 4,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      color: Colors.white,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.cloud_upload_outlined,
              size: 40,
              color: Colors.blue,
            ),
          ),
          const SizedBox(height: 15),

          const Text(
            "Upload your lab test image",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),

          Text(
            "PDF, JPG, PNG",
            style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 18),
          OutlinedButton.icon(
            icon: Icon(Icons.upload_file, color: Colors.lightBlue),
            label: Text(
              "Upload Test",
              style: TextStyle(color: Colors.lightBlue),
            ),
            onPressed: () {
              Get.bottomSheet(
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ListTile(
                        leading: Icon(Icons.camera_alt),
                        title: Text("Take Photo"),
                        onTap: () {
                          controller.pickFromCamera();
                          Get.back();
                        },
                      ),
                      ListTile(
                        leading: Icon(Icons.image),
                        title: Text("Choose from Gallery"),
                        onTap: () {
                          controller.pickFromGallery();
                          Get.back();
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
