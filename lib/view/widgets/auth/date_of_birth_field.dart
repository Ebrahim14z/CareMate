import 'package:caremate/controller/signup_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DateOfBirthField extends StatelessWidget {
  const DateOfBirthField({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SignUpController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Date Picker Field
        GestureDetector(
          onTap: () async {
            DateTime? picked = await showDatePicker(
              context: context,
              initialDate: DateTime(2000),
              firstDate: DateTime(1900),
              lastDate: DateTime.now(),
            );

            if (picked != null) {
              controller.pickDate(picked);
            }
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Obx(() {
              final date = controller.selectedDate.value;

              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    date == null
                        ? "Date of Birth"
                        : "${date.day}/${date.month}/${date.year}",
                    style: TextStyle(
                      fontSize: 15,
                      color: Color.fromARGB(255, 69, 68, 68),
                    ),
                  ),
                  const Icon(Icons.calendar_today),
                ],
              );
            }),
          ),
        ),

        const SizedBox(height: 8),

        /// Age Display
        Obx(() {
          if (controller.selectedDate.value == null) return const SizedBox();

          return Text(
            "Age: ${controller.age.value} years (${controller.ageCategory})",
            style: const TextStyle(color: Colors.white),
          );
        }),
      ],
    );
  }
}
