// import 'package:caremate/controller/pill_controller.dart';
// import 'package:caremate/data/model/pill_model.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
// import 'add_edit_bottom_sheet.dart';

// class PillCard extends StatelessWidget {
//   final PillModel pill;

//   const PillCard({super.key, required this.pill});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<PillController>();

//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 300),
//       margin: const EdgeInsets.only(bottom: 20),
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: pill.taken ? Colors.green.shade50 : Colors.white,
//         borderRadius: BorderRadius.circular(30),
//       ),
//       child: Dismissible(
//         key: ValueKey(pill.id),
//         onDismissed: (_) => controller.delete(pill.id),
//         child: Row(
//           children: [
//             const CircleAvatar(
//               backgroundColor: Color(0xFF6A5AE0),
//               child: Icon(Icons.medication, color: Colors.white),
//             ),
//             const SizedBox(width: 15),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     pill.name,
//                     style: const TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   Text(DateFormat.jm().format(pill.time)),
//                 ],
//               ),
//             ),
//             IconButton(
//               icon: Icon(
//                 Icons.check_circle,
//                 color: pill.taken ? Colors.green : Colors.grey,
//               ),
//               onPressed: () => controller.toggle(pill.id),
//             ),
//             IconButton(
//               icon: const Icon(Icons.edit),
//               onPressed: () => AddEditBottomSheet.show(
//                 id: pill.id,
//                 oldName: pill.name,
//                 oldTime: pill.time,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
// import 'package:caremate/controller/pill_controller.dart';
// import 'package:caremate/data/model/pill_model.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
// import 'add_edit_bottom_sheet.dart';

// class PillCard extends StatelessWidget {
//   final PillModel pill;

//   const PillCard({super.key, required this.pill});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<PillController>();

//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 300),
//       margin: const EdgeInsets.only(bottom: 20),
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: pill.taken ? Colors.green.shade50 : Colors.white,
//         borderRadius: BorderRadius.circular(30),
//       ),
//       child: Dismissible(
//         key: ValueKey(pill.id),
//         onDismissed: (_) => controller.delete(pill.id),
//         child: Row(
//           children: [
//             const CircleAvatar(
//               backgroundColor: Color(0xFF6A5AE0),
//               child: Icon(Icons.medication, color: Colors.white),
//             ),
//             const SizedBox(width: 15),

//             /// name + time
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     pill.name,
//                     style: const TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   Text(DateFormat.jm().format(pill.time)),
//                 ],
//               ),
//             ),

//             /// taken
//             IconButton(
//               icon: Icon(
//                 Icons.check_circle,
//                 color: pill.taken ? Colors.green : Colors.grey,
//               ),
//               onPressed: () => controller.toggle(pill.id),
//             ),

//             /// edit
//             IconButton(
//               icon: const Icon(Icons.edit),
//               onPressed: () => AddEditBottomSheet.show(
//                 id: pill.id,
//                 oldName: pill.name,
//                 oldTime: pill.time,
//               ),
//             ),

//             /// delete button 🔥
//             IconButton(
//               icon: const Icon(Icons.delete, color: Colors.red),
//               onPressed: () {
//                 Get.defaultDialog(
//                   title: "Delete medicine",
//                   middleText: "Are you sure you want to delete this medicine?",
//                   textConfirm: "Delete",
//                   textCancel: "Cancel",
//                   confirmTextColor: Colors.white,
//                   buttonColor: Colors.red,
//                   onConfirm: () {
//                     controller.delete(pill.id);
//                     Get.back();
//                   },
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:caremate/controller/pill_controller.dart';
import 'package:caremate/data/model/pill_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'add_edit_bottom_sheet.dart';

class PillCard extends StatelessWidget {
  final PillModel pill;

  const PillCard({super.key, required this.pill});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PillController>();

    return Dismissible(
      key: ValueKey(pill.id),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        alignment: Alignment.centerRight,
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(30),
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (_) => controller.delete(pill.id),

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: pill.taken ? Colors.green.shade50 : Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            /// icon
            CircleAvatar(
              backgroundColor: pill.taken
                  ? Colors.green
                  : const Color(0xFF6A5AE0),
              child: const Icon(Icons.medication, color: Colors.white),
            ),

            const SizedBox(width: 15),

            /// name + time
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    pill.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    DateFormat.jm().format(pill.time),
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),

            /// taken button
            IconButton(
              icon: Icon(
                Icons.check_circle,
                color: pill.taken ? Colors.green : Colors.grey,
              ),
              onPressed: () => controller.toggle(pill.id),
            ),

            /// edit
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () => AddEditBottomSheet.show(
                id: pill.id,
                oldName: pill.name,
                oldTime: pill.time,
              ),
            ),

            /// delete button
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                Get.defaultDialog(
                  title: "Delete medicine",
                  middleText: "Are you sure you want to delete this medicine?",
                  textConfirm: "Delete",
                  textCancel: "Cancel",
                  confirmTextColor: Colors.white,
                  buttonColor: Colors.red,
                  onConfirm: () {
                    controller.delete(pill.id);
                    Get.back();
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
