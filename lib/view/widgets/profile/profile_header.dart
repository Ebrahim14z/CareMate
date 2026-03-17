import 'package:caremate/controller/profile_Controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'profile_avatar.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(blurRadius: 10, color: Colors.black.withOpacity(.05)),
        ],
      ),
      child: Column(
        children: [
          const ProfileAvatar(),
          const SizedBox(height: 10),

          Obx(
            () => Text(
              controller.name.value,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 5),

          Obx(
            () => Text(
              controller.email.value,
              style: const TextStyle(color: Colors.grey),
            ),
          ),

          const SizedBox(height: 12),

          ElevatedButton(onPressed: () {}, child: const Text("Edit Profile")),
        ],
      ),
    );
  }
}
