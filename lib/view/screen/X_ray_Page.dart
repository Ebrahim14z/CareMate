// import 'package:caremate/controller/xray_controller.dart';
// import 'package:caremate/view/widgets/Xray/ai_result_card.dart';
// import 'package:caremate/view/widgets/Xray/hero_card.dart';
// import 'package:caremate/view/widgets/Xray/preview_card.dart';
// import 'package:caremate/view/widgets/Xray/upload_card.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class XrayScreen extends StatelessWidget {
//   XrayScreen({super.key});

//   final XrayController controller = Get.put(XrayController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xffF6F8FB),
//       appBar: AppBar(
//         title: const Text(
//           "X_Ray analysis",
//           style: TextStyle(color: Colors.white),
//         ),
//         centerTitle: true,
//         backgroundColor: Colors.blue,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             /// 🩺 Hero Section
//             const HeroCard(),

//             const SizedBox(height: 20),

//             /// ⬆️ Upload Section
//             UploadCard(
//               onCamera: () {
//                 controller.pickFromCamera;
//               },
//               onGallery: () {
//                 controller.pickFromGallery;
//               },
//             ),

//             const SizedBox(height: 20),

//             /// 🖼 Preview Section
//             Obx(() {
//               if (controller.selectedImage.value == null) {
//                 return const SizedBox();
//               }

//               return PreviewCard(
//                 image: controller.selectedImage.value!,

//                 onAnalyze: () {
//                   controller.analyzeXray;
//                 },
//                 onDelete: () {
//                   controller.deleteImage;
//                 },
//               );
//             }),

//             const SizedBox(height: 20),

//             /// 🤖 AI Result Section
//             // Obx(() {
//             //   if (!controller.isAnalyzed.value) {
//             //     return const SizedBox();
//             //   }

//             //   // return const AiResultCard(diagnosis: '',, onFindDoctor: () {  },);
//             // }),
//           ],
//         ),
//       ),
//     );
//   }
// }
// import 'package:caremate/controller/xray_controller.dart';
// import 'package:caremate/view/widgets/Xray/ai_result_card.dart';
// import 'package:caremate/view/widgets/Xray/hero_card.dart';
// import 'package:caremate/view/widgets/Xray/preview_card.dart';
// import 'package:caremate/view/widgets/Xray/upload_card.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class XrayScreen extends StatelessWidget {
//   XrayScreen({super.key});

//   final XrayController controller = Get.put(XrayController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xffF6F8FB),
//       appBar: AppBar(
//         title: const Text(
//           "X-Ray Analysis",
//           style: TextStyle(color: Colors.white),
//         ),
//         centerTitle: true,
//         backgroundColor: Colors.blue,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             /// 🩺 Hero Section
//             const HeroCard(),

//             const SizedBox(height: 20),

//             /// ⬆️ Upload Section
//             UploadCard(
//               onCamera: () {
//                 controller.pickFromCamera(); // ✅ FIXED
//               },
//               onGallery: () {
//                 controller.pickFromGallery(); // ✅ FIXED
//               },
//             ),

//             const SizedBox(height: 20),

//             /// 🖼 Preview Section
//             Obx(() {
//               if (controller.selectedImage.value == null) {
//                 return const SizedBox();
//               }

//               return PreviewCard(
//                 image: controller.selectedImage.value!,
//                 onAnalyze: () {
//                   controller.analyzeXray(); // ✅ FIXED
//                 },
//                 onDelete: () {
//                   controller.deleteImage(); // ✅ FIXED
//                 },
//               );
//             }),

//             const SizedBox(height: 20),

//             /// ⏳ Loading Indicator
//             Obx(() {
//               if (controller.isLoading.value) {
//                 return const Padding(
//                   padding: EdgeInsets.all(20),
//                   child: CircularProgressIndicator(),
//                 );
//               }
//               return const SizedBox();
//             }),

//             /// 🤖 AI Result Section
//             Obx(() {
//               if (!controller.isAnalyzed.value ||
//                   controller.diagnosisResult.value.isEmpty) {
//                 return const SizedBox();
//               }

//               return AiResultCard(
//                 diagnosis: controller.diagnosisResult.value,
//                 onFindDoctor: () {
//                   // هنا ممكن توديه لصفحة اختيار دكتور
//                 },
//               );
//             }),

//             /// 🤖 AI Result Section
//             Obx(() {
//               if (!controller.isAnalyzed.value ||
//                   controller.diagnosisResult.value.isEmpty) {
//                 return const SizedBox();
//               }

//               return Column(
//                 children: [
//                   AiResultCard(
//                     diagnosis: controller.diagnosisResult.value,
//                     onFindDoctor: () {},
//                   ),

//                   const SizedBox(height: 12),

//                   ElevatedButton.icon(
//                     onPressed: () {
//                       controller.saveResult(); // ⭐ الجديد
//                     },
//                     icon: const Icon(Icons.save),
//                     label: const Text("Save Result"),
//                   ),
//                 ],
//               );
//             }),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:caremate/controller/xray_controller.dart';
import 'package:caremate/view/widgets/Xray/ai-result_card2.dart';
import 'package:caremate/view/widgets/Xray/ai_result_card.dart';
import 'package:caremate/view/widgets/Xray/hero_card.dart';
import 'package:caremate/view/widgets/Xray/preview_card.dart';
import 'package:caremate/view/widgets/Xray/upload_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class XrayScreen extends StatelessWidget {
  XrayScreen({super.key});

  final XrayController controller = Get.put(XrayController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F8FB),
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          "X-Ray Analysis",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      endDrawer: Drawer(
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xff2563EB), Color(0xff60A5FA)],
                  ),
                ),
                child: const Text(
                  "Analysis History",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              // List
              Expanded(
                child: Obx(() {
                  if (controller.historyList.isEmpty) {
                    return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.history,
                            size: 48,
                            color: Color(0xff94A3B8),
                          ),
                          SizedBox(height: 12),
                          Text(
                            "No history yet",
                            style: TextStyle(color: Color(0xff94A3B8)),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: controller.historyList.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final item = controller.historyList[index];
                      final imageUrl = item['image_url'] ?? "";
                      final diagnosis = item['diagnosis'] ?? "";
                      final createdAt = item['created_at']?.toString() ?? "";

                      return GestureDetector(
                        onTap: () async {
                          Get.back();

                          await Future.delayed(
                            const Duration(milliseconds: 300),
                          );

                          Get.dialog(
                            AiResultCard2(
                              diagnosis: item['diagnosis'],
                              imageUrl: item['image_url'],
                              date: item['created_at'].toString(),

                              onDelete: () {
                                controller.deleteHistory(item['id']);
                                Get.back();
                              },

                              onClose: () {
                                Get.back();
                              },
                            ),
                          );
                        },

                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.blue.withOpacity(0.06),
                                blurRadius: 10,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              // Image
                              ClipRRect(
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(16),
                                  bottomLeft: Radius.circular(16),
                                ),
                                child: imageUrl.isNotEmpty
                                    ? Image.network(
                                        imageUrl,
                                        width: 80,
                                        height: 80,
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) => Container(
                                          width: 80,
                                          height: 80,
                                          color: const Color(0xffEEF4FF),
                                          child: const Icon(
                                            Icons.image_not_supported,
                                            color: Color(0xff94A3B8),
                                          ),
                                        ),
                                      )
                                    : Container(
                                        width: 80,
                                        height: 80,
                                        color: const Color(0xffEEF4FF),
                                        child: const Icon(
                                          Icons.image,
                                          color: Color(0xff94A3B8),
                                        ),
                                      ),
                              ),

                              const SizedBox(width: 12),

                              // Diagnosis + Date
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        diagnosis,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xff1E293B),
                                        ),
                                      ),

                                      const SizedBox(height: 6),

                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.calendar_today_outlined,
                                            size: 12,
                                            color: Color(0xff94A3B8),
                                          ),
                                          const SizedBox(width: 4),
                                          Expanded(
                                            child: Text(
                                              createdAt,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                fontSize: 11,
                                                color: Color(0xff94A3B8),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              const Padding(
                                padding: EdgeInsets.only(right: 12),
                                child: Icon(
                                  Icons.chevron_right,
                                  color: Color(0xff94A3B8),
                                  size: 18,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const HeroCard(),
            const SizedBox(height: 20),

            /// ⬆️ Upload Section
            UploadCard(
              onCamera: controller.pickFromCamera,
              onGallery: controller.pickFromGallery,
            ),

            const SizedBox(height: 20),

            /// 🖼 Preview Section
            Obx(() {
              if (controller.selectedImage.value == null) {
                return const SizedBox();
              }

              return PreviewCard(
                image: controller.selectedImage.value!,
                onAnalyze: controller.handleAnalyzeClick,
                onDelete: controller.deleteImage,
                child: controller.isLoading.value
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text("Analyze X-ray"),
              );
            }),

            const SizedBox(height: 20),

            /// ⏳ Loading
            Obx(() {
              if (controller.isLoading.value) {
                return const Padding(
                  padding: EdgeInsets.all(20),
                  child: CircularProgressIndicator(),
                );
              }
              return const SizedBox();
            }),

            /// 🤖 Result + Save
            Obx(() {
              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),

                transitionBuilder: (child, animation) {
                  final slideAnimation = Tween<Offset>(
                    begin: const Offset(0, 0.2),
                    end: Offset.zero,
                  ).animate(animation);

                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: slideAnimation,
                      child: child,
                    ),
                  );
                },

                child:
                    (!controller.isAnalyzed.value ||
                        controller.diagnosisResult.value.isEmpty)
                    ? const SizedBox(key: ValueKey("empty"))
                    : Column(
                        key: ValueKey(controller.diagnosisResult.value),
                        children: [
                          AiResultCard(
                            diagnosis: controller.diagnosisResult.value,
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton.icon(
                            onPressed: controller.saveResult,
                            icon: const Icon(Icons.save),
                            label: const Text("Save Result"),
                          ),
                        ],
                      ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
