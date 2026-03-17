// import 'package:caremate/controller/pill_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class DateSelector extends StatelessWidget {
//   const DateSelector({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<PillController>();

//     return SizedBox(
//       height: 80,
//       child: Obx(() {
//         final selected = controller.selectedDate.value;

//         return ListView.builder(
//           scrollDirection: Axis.horizontal,
//           itemCount: 7,
//           itemBuilder: (context, index) {
//             final now = DateTime.now();
//             final date = now.add(Duration(days: index));

//             final isSelected =
//                 selected.year == date.year &&
//                 selected.month == date.month &&
//                 selected.day == date.day;

//             return GestureDetector(
//               onTap: () => controller.selectedDate.value = date,
//               child: Container(
//                 width: 60,
//                 margin: const EdgeInsets.symmetric(horizontal: 8),
//                 decoration: BoxDecoration(
//                   color: isSelected
//                       ? Colors.white
//                       : Colors.white.withOpacity(0.2),
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       "${date.day}",
//                       style: TextStyle(
//                         color: isSelected ? Colors.black : Colors.white,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Text(
//                       [
//                         "Sun",
//                         "Mon",
//                         "Tue",
//                         "Wed",
//                         "Thu",
//                         "Fri",
//                         "Sat",
//                       ][date.weekday % 7],
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: isSelected ? Colors.black : Colors.white,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         );
//       }),
//     );
//   }
// }
import 'package:caremate/controller/pill_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DateSelector extends StatelessWidget {
  const DateSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PillController>();

    return SizedBox(
      height: 90,
      child: Obx(() {
        final selected = controller.selectedDate.value;

        return ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: 7,
          itemBuilder: (context, index) {
            final now = DateTime.now();
            final date = now.add(Duration(days: index));

            final hasPills = controller.pills.any(
              (pill) =>
                  pill.date.year == date.year &&
                  pill.date.month == date.month &&
                  pill.date.day == date.day,
            );

            final isSelected =
                selected.year == date.year &&
                selected.month == date.month &&
                selected.day == date.day;

            return GestureDetector(
              onTap: () => controller.selectedDate.value = date,
              child: Container(
                width: 60,
                margin: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.white
                      : Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "${date.day}",
                      style: TextStyle(
                        color: isSelected ? Colors.black : Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      [
                        "Sun",
                        "Mon",
                        "Tue",
                        "Wed",
                        "Thu",
                        "Fri",
                        "Sat",
                      ][date.weekday % 7],
                      style: TextStyle(
                        fontSize: 12,
                        color: isSelected ? Colors.black : Colors.white,
                      ),
                    ),
                    if (hasPills)
                      Container(
                        margin: const EdgeInsets.only(top: 4),
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
