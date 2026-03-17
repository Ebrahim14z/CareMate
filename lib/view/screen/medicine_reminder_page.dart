// import 'package:caremate/controller/pill_controller.dart';
// import 'package:caremate/view/widgets/reminder/add_edit_bottom_sheet.dart';
// import 'package:caremate/view/widgets/reminder/pill_card.dart';
// import 'package:caremate/view/widgets/reminder/date_selector.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class PillReminderPage extends StatelessWidget {
//   const PillReminderPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<PillController>();
//     return Scaffold(
//       floatingActionButton: FloatingActionButton.extended(
//         backgroundColor: const Color(0xFF6A5AE0),
//         onPressed: () => AddEditBottomSheet.show(),
//         icon: const Icon(Icons.add),
//         label: const Text("Add"),
//       ),
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xFF6A5AE0), Color(0xFF8E7BFF)],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: SafeArea(
//           child: Column(
//             children: [
//               const SizedBox(height: 20),
//               const DateSelector(),

//               const SizedBox(height: 20),
//               Expanded(
//                 child: Obx(() {
//                   final selected = controller.selectedDate.value;

//                   final pills = controller.pills.where((pill) {
//                     return pill.date.year == selected.year &&
//                         pill.date.month == selected.month &&
//                         pill.date.day == selected.day;
//                   }).toList();
//                   pills.sort((a, b) => a.time.compareTo(b.time));
//                   if (pills.isEmpty) {
//                     return Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: const [
//                         Icon(
//                           Icons.medication_outlined,
//                           size: 80,
//                           color: Colors.white70,
//                         ),
//                         SizedBox(height: 15),
//                         Text(
//                           "No medicines today",
//                           style: TextStyle(color: Colors.white, fontSize: 16),
//                         ),
//                       ],
//                     );
//                   }

//                   return AnimatedSwitcher(
//                     duration: const Duration(milliseconds: 300),
//                     child: ListView.builder(
//                       key: ValueKey(pills.length),
//                       padding: const EdgeInsets.all(20),
//                       itemCount: pills.length,
//                       itemBuilder: (context, index) {
//                         return PillCard(pill: pills[index]);
//                       },
//                     ),
//                   );
//                 }),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:caremate/controller/pill_controller.dart';
import 'package:caremate/view/widgets/reminder/add_edit_bottom_sheet.dart';
import 'package:caremate/view/widgets/reminder/pill_card.dart';
import 'package:caremate/view/widgets/reminder/date_selector.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PillReminderPage extends StatelessWidget {
  const PillReminderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PillController>();

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 84, 106, 245),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 84, 106, 245),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () {
            Get.back(); // يرجع للـ Home
          },
        ),
        title: const Text(
          "Medicine Reminder 💊",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Colors.white,
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        elevation: 6,
        backgroundColor: const Color.fromARGB(255, 84, 106, 245),
        foregroundColor: Colors.white,
        onPressed: () => AddEditBottomSheet.show(),
        icon: const Icon(Icons.add),
        label: const Text(
          "Add Medicine",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            /// 🔹 Date Selector
            const DateSelector(),

            const SizedBox(height: 20),

            /// 🔹 White Container (Main Content)
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Color(0xFFF5F7FB),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: Obx(() {
                  final selected = controller.selectedDate.value;

                  final pills = controller.pills.where((pill) {
                    return pill.date.year == selected.year &&
                        pill.date.month == selected.month &&
                        pill.date.day == selected.day;
                  }).toList();

                  pills.sort((a, b) => a.time.compareTo(b.time));

                  if (pills.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(
                            Icons.medication_outlined,
                            size: 80,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 15),
                          Text(
                            "No medicines today",
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                        ],
                      ),
                    );
                  }

                  return Column(
                    children: [
                      const SizedBox(height: 20),

                      /// 🔹 Counter
                      Text(
                        "${pills.length} Medicines Today",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF6A5AE0),
                        ),
                      ),

                      const SizedBox(height: 15),

                      /// 🔹 List
                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          itemCount: pills.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: PillCard(pill: pills[index]),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
