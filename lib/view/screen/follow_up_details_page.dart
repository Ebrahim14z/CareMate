import 'package:caremate/controller/follow_up_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FollowUpDetailsPage extends StatelessWidget {
  final Map followUp;

  FollowUpDetailsPage({super.key, required this.followUp});

  final FollowUpController controller = Get.find<FollowUpController>();

  @override
  Widget build(BuildContext context) {
    final questions = followUp['follow_up_questions'];

    return Scaffold(
      appBar: AppBar(title: const Text("Follow-Up Details")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: questions.length,
        itemBuilder: (context, index) {
          final question = questions[index];
          final answerController = TextEditingController();

          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            margin: const EdgeInsets.only(bottom: 20),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    question['question'],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: answerController,
                    decoration: const InputDecoration(
                      hintText: "Type your answer...",
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 3,
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      controller.submitAnswer(
                        requestId: followUp['id'],
                        questionId: question['id'],
                        answer: answerController.text,
                      );
                    },
                    child: const Text("Submit"),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
