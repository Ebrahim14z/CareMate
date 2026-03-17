import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:caremate/controller/homepage_controller.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Good Morning 👋",
              style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
            ),

            const SizedBox(height: 5),

            Obx(
              () => Text(
                controller.username.value,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),

        GestureDetector(
          onTap: controller.goToProfile,
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person, color: Colors.blue),
          ),
        ),
      ],
    );
  }
}
