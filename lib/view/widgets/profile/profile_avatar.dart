// import 'package:caremate/controller/profile_Controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class ProfileAvatar extends StatelessWidget {
//   const ProfileAvatar({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<ProfileController>();

//     return Obx(() {
//       // final image = controller.imageUrl.value;
//       final name = controller.name.value;

//       final firstLetter = name.isNotEmpty ? name[0].toUpperCase() : "U";

//       return CircleAvatar(
//         radius: 40,
//         backgroundColor: Colors.blue.shade100,
//         backgroundImage: image.isNotEmpty ? NetworkImage(image) : null,
//         child: image.isEmpty
//             ? Text(
//                 firstLetter,
//                 style: const TextStyle(
//                   fontSize: 28,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.blue,
//                 ),
//               )
//             : null,
//       );
//     });
//   }
// }
// import 'package:caremate/controller/profile_Controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class ProfileAvatar extends StatelessWidget {
//   const ProfileAvatar({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<ProfileController>();

//     return Obx(() {
//       final name = controller.name.value;

//       final firstLetter = name.isNotEmpty ? name[0].toUpperCase() : "U";

//       return CircleAvatar(
//         radius: 40,
//         backgroundColor: Colors.blue.shade100,
//         child: Text(
//           firstLetter,
//           style: const TextStyle(
//             fontSize: 28,
//             fontWeight: FontWeight.bold,
//             color: Colors.blue,
//           ),
//         ),
//       );
//     });
//   }
// }

import 'package:caremate/controller/profile_Controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();

    return Obx(() {
      final name = controller.name.value;
      final image = controller.profileImage.value;
      final firstLetter = name.isNotEmpty ? name[0].toUpperCase() : "U";

      return GestureDetector(
        onTap: controller.pickAndUploadImage,
        child: Stack(
          children: [
            // Avatar
            CircleAvatar(
              radius: 40,
              backgroundColor: Colors.blue.shade100,
              backgroundImage: image.isNotEmpty ? NetworkImage(image) : null,
              child: image.isEmpty
                  ? Text(
                      firstLetter,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    )
                  : null,
            ),

            // Camera icon
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xff6C63FF), Color(0xff9B59B6)],
                  ),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: const Icon(
                  Icons.camera_alt,
                  color: Colors.white,
                  size: 13,
                ),
              ),
            ),

            // Loading overlay
            if (controller.isLoading.value)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.4),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  ),
                ),
              ),
          ],
        ),
      );
    });
  }
}
