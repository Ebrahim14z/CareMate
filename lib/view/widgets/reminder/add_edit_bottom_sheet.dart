// import 'package:caremate/controller/pill_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class AddEditBottomSheet {
//   static void show({String? id, String? oldName, DateTime? oldTime}) {
//     final controller = Get.find<PillController>();
//     final nameController = TextEditingController(text: oldName);
//     DateTime? selectedTime = oldTime;

//     Get.bottomSheet(
//       Container(
//         padding: const EdgeInsets.all(20),
//         decoration: const BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             TextField(
//               controller: nameController,
//               decoration: const InputDecoration(labelText: "Medicine Name"),
//             ),
//             const SizedBox(height: 15),
//             ElevatedButton(
//               onPressed: () async {
//                 final time = await showTimePicker(
//                   context: Get.context!,
//                   initialTime: TimeOfDay.now(),
//                 );
//                 if (time != null) {
//                   selectedTime = DateTime(
//                     DateTime.now().year,
//                     DateTime.now().month,
//                     DateTime.now().day,
//                     time.hour,
//                     time.minute,
//                   );
//                 }
//               },
//               child: const Text("Select Time"),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () {
//                 if (selectedTime == null) return;

//                 if (id == null) {
//                   controller.add(nameController.text, selectedTime!);
//                 } else {
//                   controller.updatee(id, nameController.text, selectedTime!);
//                 }

//                 Get.back();
//               },
//               child: const Text("Save"),
//             ),
//           ],
//         ),
//       ),
//       isScrollControlled: true,
//     );
//   }
// }
import 'package:caremate/controller/pill_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AddEditBottomSheet {
  static void show({String? id, String? oldName, DateTime? oldTime}) {
    final controller = Get.find<PillController>();
    final nameController = TextEditingController(text: oldName);
    DateTime? selectedTime = oldTime;

    Get.bottomSheet(
      StatefulBuilder(
        builder: (context, setState) {
          return Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: "Medicine Name",
                    prefixIcon: const Icon(Icons.medication),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                InkWell(
                  onTap: () async {
                    final time = await showTimePicker(
                      context: Get.context!,
                      initialTime: TimeOfDay.now(),
                    );

                    if (time != null) {
                      final selectedDate = controller.selectedDate.value;

                      selectedTime = DateTime(
                        selectedDate.year,
                        selectedDate.month,
                        selectedDate.day,
                        time.hour,
                        time.minute,
                      );
                      setState(() {});
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.access_time),
                        const SizedBox(width: 10),
                        Text(
                          selectedTime == null
                              ? "Select Time"
                              : DateFormat.jm().format(selectedTime!),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6A5AE0),
                      padding: const EdgeInsets.all(15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    onPressed: () {
                      if (selectedTime == null ||
                          nameController.text.trim().isEmpty)
                        return;

                      if (id == null) {
                        controller.add(nameController.text, selectedTime!);
                      } else {
                        controller.updatee(
                          id,
                          nameController.text,
                          selectedTime!,
                        );
                      }

                      Get.back();
                    },
                    child: const Text(
                      "Save",
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
      isScrollControlled: true,
    );
  }
}
