// import 'package:caremate/controller/follow_up_controller.dart';
// import 'package:caremate/view/screen/follow_up_details_page.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class FollowUpsPage extends StatelessWidget {
//   FollowUpsPage({super.key});

//   final FollowUpController controller = Get.put(FollowUpController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("My Follow-Ups"), centerTitle: true),
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return const Center(child: CircularProgressIndicator());
//         }

//         if (controller.followUps.isEmpty) {
//           return const Center(child: Text("No follow-ups yet"));
//         }

//         return ListView.builder(
//           padding: const EdgeInsets.all(16),
//           itemCount: controller.followUps.length,
//           itemBuilder: (context, index) {
//             final item = controller.followUps[index];

//             return Card(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               margin: const EdgeInsets.only(bottom: 16),
//               child: ListTile(
//                 title: Text(
//                   item['title'],
//                   style: const TextStyle(fontWeight: FontWeight.bold),
//                 ),
//                 subtitle: Text(item['description'] ?? ""),
//                 trailing: const Icon(Icons.arrow_forward_ios),
//                 onTap: () {
//                   Get.to(() => FollowUpDetailsPage(followUp: item));
//                 },
//               ),
//             );
//           },
//         );
//       }),
//     );
//   }
// }
import 'package:caremate/controller/follow_up_controller.dart';
import 'package:caremate/view/screen/follow_up_details_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FollowUpsPage extends StatelessWidget {
  FollowUpsPage({super.key});

  final FollowUpController controller = Get.put(FollowUpController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: const Icon(
            Icons.arrow_back_ios,
            color: Color(0xff1E293B),
            size: 20,
          ),
        ),
        title: const Text(
          "My Follow-Ups",
          style: TextStyle(
            color: Color(0xff1E293B),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xff2563EB)),
          );
        }

        if (controller.followUps.isEmpty) {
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
                    Icons.assignment_outlined,
                    color: Color(0xff2563EB),
                    size: 34,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  "No Follow-Ups Yet",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff1E293B),
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  "Your doctor hasn't assigned any follow-ups.",
                  style: TextStyle(fontSize: 13, color: Color(0xff94A3B8)),
                ),
              ],
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(20),
          itemCount: controller.followUps.length,
          separatorBuilder: (_, __) => const SizedBox(height: 14),
          itemBuilder: (context, index) {
            final item = controller.followUps[index];
            final status = item['status'] ?? 'pending';
            final questions = item['follow_up_questions'] as List? ?? [];

            return GestureDetector(
              onTap: () => Get.to(() => FollowUpDetailsPage(followUp: item)),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withOpacity(0.07),
                      blurRadius: 14,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Top color bar
                    Container(
                      height: 4,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xff2563EB), Color(0xff60A5FA)],
                        ),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20),
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          // Icon
                          Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              color: const Color(0xffEEF4FF),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(
                              Icons.assignment_outlined,
                              color: Color(0xff2563EB),
                              size: 26,
                            ),
                          ),

                          const SizedBox(width: 14),

                          // Info
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['title'] ?? "",
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xff1E293B),
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  item['description'] ?? "",
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Color(0xff64748B),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                // Questions count
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.help_outline_rounded,
                                      size: 13,
                                      color: Color(0xff94A3B8),
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      "${questions.length} Questions",
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Color(0xff94A3B8),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 10),

                          // Status + Arrow
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: _getStatusColor(
                                    status,
                                  ).withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 6,
                                      height: 6,
                                      decoration: BoxDecoration(
                                        color: _getStatusColor(status),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      _capitalizeStatus(status),
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: _getStatusColor(status),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 10),
                              const Icon(
                                Icons.arrow_forward_ios,
                                size: 14,
                                color: Color(0xff94A3B8),
                              ),
                            ],
                          ),
                        ],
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

  Color _getStatusColor(String status) {
    switch (status) {
      case "completed":
        return const Color(0xff22C55E);
      case "cancelled":
        return const Color(0xffEF4444);
      default:
        return const Color(0xffF59E0B);
    }
  }

  String _capitalizeStatus(String status) {
    if (status.isEmpty) return "";
    return status[0].toUpperCase() + status.substring(1);
  }
}
