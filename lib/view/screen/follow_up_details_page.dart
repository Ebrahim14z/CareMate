// import 'package:caremate/controller/follow_up_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class FollowUpDetailsPage extends StatelessWidget {
//   final Map followUp;

//   FollowUpDetailsPage({super.key, required this.followUp});

//   final FollowUpController controller = Get.find<FollowUpController>();

//   @override
//   Widget build(BuildContext context) {
//     print("=== FOLLOW UP DATA: $followUp ===");
//     print("=== QUESTIONS: ${followUp['follow_up_questions']} ===");
//     final List questions = followUp['follow_up_questions'] ?? [];
//     print("📦 FOLLOW UP DATA: $followUp");
//     return Scaffold(
//       appBar: AppBar(title: const Text("Follow-Up Details")),
//       body: questions.isEmpty
//           ? const Center(child: Text("No Questions Found"))
//           : ListView.builder(
//               padding: const EdgeInsets.all(16),
//               itemCount: questions.length,
//               itemBuilder: (context, index) {
//                 final question = questions[index];
//                 final answerController = TextEditingController();

//                 return Card(
//                   margin: const EdgeInsets.only(bottom: 20),
//                   child: Padding(
//                     padding: const EdgeInsets.all(16),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           question['question'] ?? "",
//                           style: const TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 16,
//                           ),
//                         ),
//                         const SizedBox(height: 10),
//                         TextField(
//                           controller: answerController,
//                           decoration: const InputDecoration(
//                             hintText: "Type your answer...",
//                             border: OutlineInputBorder(),
//                           ),
//                           maxLines: 3,
//                         ),
//                         const SizedBox(height: 10),
//                         ElevatedButton(
//                           onPressed: () {
//                             controller.submitAnswer(
//                               requestId: followUp['id'],
//                               questionId: question['id'],
//                               answer: answerController.text,
//                             );
//                           },
//                           child: const Text("Submit"),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//     );
//   }
// }
import 'package:caremate/controller/follow_up_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FollowUpDetailsPage extends StatelessWidget {
  final Map followUp;

  FollowUpDetailsPage({super.key, required this.followUp});

  final FollowUpController controller = Get.find<FollowUpController>();

  @override
  Widget build(BuildContext context) {
    final List questions = followUp['follow_up_questions'] ?? [];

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
          "Follow-Up Details",
          style: TextStyle(
            color: Color(0xff1E293B),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: questions.isEmpty
          ? Center(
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
                      Icons.help_outline_rounded,
                      color: Color(0xff2563EB),
                      size: 34,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "No Questions Found",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff1E293B),
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "Your doctor hasn't added any questions yet.",
                    style: TextStyle(fontSize: 13, color: Color(0xff94A3B8)),
                  ),
                ],
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: questions.length,
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final question = questions[index];
                final answerController = TextEditingController();
                final isSubmitted = false.obs;

                return Container(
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
                      // Top bar
                      Container(
                        height: 4,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xff2563EB), Color(0xff60A5FA)],
                          ),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(20),
                            topRight: Radius.circular(20),
                          ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Question number + text
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 30,
                                  height: 30,
                                  decoration: BoxDecoration(
                                    color: const Color(0xffEEF4FF),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "${index + 1}",
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xff2563EB),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    question['question'] ?? "",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                      color: Color(0xff1E293B),
                                      height: 1.4,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 14),

                            // Text field
                            Container(
                              decoration: BoxDecoration(
                                color: const Color(0xffF8FAFF),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: const Color(0xffE2E8F0),
                                  width: 1.5,
                                ),
                              ),
                              child: TextField(
                                controller: answerController,
                                maxLines: 3,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xff1E293B),
                                ),
                                decoration: const InputDecoration(
                                  hintText: "Type your answer...",
                                  hintStyle: TextStyle(
                                    color: Color(0xffCBD5E1),
                                    fontSize: 14,
                                  ),
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.all(14),
                                ),
                              ),
                            ),

                            const SizedBox(height: 14),

                            // Submit button
                            Obx(
                              () => GestureDetector(
                                onTap: isSubmitted.value
                                    ? null
                                    : () async {
                                        if (answerController.text
                                            .trim()
                                            .isEmpty) {
                                          Get.snackbar(
                                            "Warning",
                                            "Please type your answer first",
                                            backgroundColor: const Color(
                                              0xffFFFBEB,
                                            ),
                                            colorText: const Color(0xffF59E0B),
                                            snackPosition: SnackPosition.BOTTOM,
                                          );
                                          return;
                                        }
                                        await controller.submitAnswer(
                                          requestId: followUp['id'],
                                          questionId: question['id'],
                                          answer: answerController.text,
                                        );
                                        isSubmitted.value = true;
                                      },
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: isSubmitted.value
                                        ? null
                                        : const LinearGradient(
                                            colors: [
                                              Color(0xff2563EB),
                                              Color(0xff60A5FA),
                                            ],
                                            begin: Alignment.centerLeft,
                                            end: Alignment.centerRight,
                                          ),
                                    color: isSubmitted.value
                                        ? const Color(0xffEEFDF4)
                                        : null,
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        isSubmitted.value
                                            ? Icons.check_circle_rounded
                                            : Icons.send_rounded,
                                        color: isSubmitted.value
                                            ? const Color(0xff22C55E)
                                            : Colors.white,
                                        size: 18,
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        isSubmitted.value
                                            ? "Submitted"
                                            : "Submit Answer",
                                        style: TextStyle(
                                          color: isSubmitted.value
                                              ? const Color(0xff22C55E)
                                              : Colors.white,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
