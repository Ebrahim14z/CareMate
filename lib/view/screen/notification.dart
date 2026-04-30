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
import 'package:caremate/controller/notification_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationPage extends StatelessWidget {
  NotificationPage({super.key});

  final NotificationController controller = Get.find<NotificationController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notifications")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.notifications.isEmpty) {
          return const Center(child: Text("No notifications yet"));
        }

        return ListView.builder(
          itemCount: controller.notifications.length,
          itemBuilder: (context, index) {
            final notification = controller.notifications[index];

            return ListTile(
              title: Text(notification["message"] ?? ""),
              subtitle: Text(notification["type"] ?? ""),
              trailing: notification["is_read"] == false
                  ? const Icon(Icons.circle, size: 10, color: Colors.blue)
                  : null,
              onTap: () {
                controller.markAsRead(notification["id"]);
              },
            );
          },
        );
      }),
    );
  }
}
