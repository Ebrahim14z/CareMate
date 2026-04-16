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
      appBar: AppBar(title: const Text("My Follow-Ups"), centerTitle: true),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.followUps.isEmpty) {
          return const Center(child: Text("No follow-ups yet"));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.followUps.length,
          itemBuilder: (context, index) {
            final item = controller.followUps[index];

            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              margin: const EdgeInsets.only(bottom: 16),
              child: ListTile(
                title: Text(
                  item['title'],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(item['description'] ?? ""),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Get.to(() => FollowUpDetailsPage(followUp: item));
                },
              ),
            );
          },
        );
      }),
    );
  }
}
