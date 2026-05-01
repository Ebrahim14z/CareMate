// import 'package:caremate/controller/notification_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class NotificationPage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     Get.put(NotificationController());

//     return Scaffold(
//       appBar: AppBar(title: const Text("Notifications")),
//       body: GetBuilder<NotificationController>(
//         builder: (controller) {
//           if (controller.isLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           if (controller.notifications.isEmpty) {
//             return const Center(child: Text("No notifications yet"));
//           }

//           return ListView.builder(
//             itemCount: controller.notifications.length,
//             itemBuilder: (context, index) {
//               final notification = controller.notifications[index];

//               return ListTile(
//                 title: Text(notification["message"]),
//                 subtitle: Text(notification["type"]),
//                 trailing: notification["is_read"] == false
//                     ? const Icon(Icons.circle, size: 10, color: Colors.blue)
//                     : null,
//                 onTap: () {
//                   controller.markAsRead(notification["id"]);
//                 },
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }
// import 'package:caremate/controller/notification_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class NotificationPage extends StatelessWidget {
//   NotificationPage({super.key});

//   final NotificationController controller = Get.find<NotificationController>();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Notifications")),
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return const Center(child: CircularProgressIndicator());
//         }

//         if (controller.notifications.isEmpty) {
//           return const Center(child: Text("No notifications yet"));
//         }

//         return ListView.builder(
//           itemCount: controller.notifications.length,
//           itemBuilder: (context, index) {
//             final notification = controller.notifications[index];

//             return ListTile(
//               title: Text(notification["message"] ?? ""),
//               subtitle: Text(notification["type"] ?? ""),
//               trailing: notification["is_read"] == false
//                   ? const Icon(Icons.circle, size: 10, color: Colors.blue)
//                   : null,
//               onTap: () {
//                 controller.markAsRead(notification["id"]);
//               },
//             );
//           },
//         );
//       }),
//     );
//   }
// }

import 'package:caremate/controller/notification_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationPage extends StatelessWidget {
  NotificationPage({super.key});

  final NotificationController controller = Get.find<NotificationController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: const Icon(
            Icons.arrow_back_ios,
            color: Color(0xff1E293B),
            size: 20,
          ),
        ),
        title: const Text(
          "Notifications",
          style: TextStyle(
            color: Color(0xff1E293B),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        actions: [
          Obx(() {
            if (controller.notifications.isEmpty) return const SizedBox();
            return TextButton(
              onPressed: () => controller.notifications.clear(),
              child: const Text(
                "Clear All",
                style: TextStyle(
                  color: Color(0xffEF4444),
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            );
          }),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xff2563EB)),
          );
        }

        if (controller.notifications.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: const Color(0xffEEF4FF),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.notifications_off_outlined,
                    color: Color(0xff2563EB),
                    size: 34,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  "No Notifications Yet",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff1E293B),
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  "You're all caught up!",
                  style: TextStyle(fontSize: 13, color: Color(0xff94A3B8)),
                ),
              ],
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(20),
          itemCount: controller.notifications.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final notification = controller.notifications[index];
            final isUnread = notification["is_read"] == false;
            final type = notification["type"] ?? "";

            return Dismissible(
              key: Key(notification["id"].toString()),
              direction: DismissDirection.endToStart,
              onDismissed: (_) {
                // حذف من الـ UI بس مش الداتابيز
                controller.notifications.removeAt(index);
              },
              background: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20),
                decoration: BoxDecoration(
                  color: const Color(0xffEF4444),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(
                  Icons.delete_outline,
                  color: Colors.white,
                  size: 26,
                ),
              ),
              child: GestureDetector(
                onTap: () => controller.markAsRead(notification["id"]),
                child: Container(
                  decoration: BoxDecoration(
                    color: isUnread ? const Color(0xffEEF4FF) : Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: isUnread
                        ? Border.all(
                            color: const Color(0xff2563EB).withOpacity(0.2),
                            width: 1,
                          )
                        : null,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withOpacity(0.06),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        // Icon
                        Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: _getTypeColor(type).withOpacity(0.12),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Icon(
                            _getTypeIcon(type),
                            color: _getTypeColor(type),
                            size: 22,
                          ),
                        ),

                        const SizedBox(width: 12),

                        // Content
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                notification["message"] ?? "",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: isUnread
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                  color: const Color(0xff1E293B),
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _capitalizeType(type),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: _getTypeColor(type),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 8),

                        // Unread dot
                        if (isUnread)
                          Container(
                            width: 10,
                            height: 10,
                            decoration: const BoxDecoration(
                              color: Color(0xff2563EB),
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }

  Color _getTypeColor(String type) {
    switch (type.toLowerCase()) {
      case "appointment":
        return const Color(0xff2563EB);
      case "medicine":
        return const Color(0xff22C55E);
      case "alert":
        return const Color(0xffEF4444);
      case "follow_up":
        return const Color(0xffF59E0B);
      default:
        return const Color(0xff2563EB);
    }
  }

  IconData _getTypeIcon(String type) {
    switch (type.toLowerCase()) {
      case "appointment":
        return Icons.calendar_today_outlined;
      case "medicine":
        return Icons.medication_outlined;
      case "alert":
        return Icons.warning_amber_outlined;
      case "follow_up":
        return Icons.assignment_outlined;
      default:
        return Icons.notifications_outlined;
    }
  }

  String _capitalizeType(String type) {
    if (type.isEmpty) return "";
    return type[0].toUpperCase() + type.substring(1).replaceAll("_", " ");
  }
}
