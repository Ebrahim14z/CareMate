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

      final firstLetter = name.isNotEmpty ? name[0].toUpperCase() : "U";

      return CircleAvatar(
        radius: 40,
        backgroundColor: Colors.blue.shade100,
        child: Text(
          firstLetter,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
      );
    });
  }
}
