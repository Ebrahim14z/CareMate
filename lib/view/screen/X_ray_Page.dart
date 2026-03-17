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
          child: Obx(() {
            if (controller.historyList.isEmpty) {
              return const Center(child: Text("No history yet"));
            }

            return ListView.builder(
              itemCount: controller.historyList.length,
              itemBuilder: (context, index) {
                final item = controller.historyList[index];

                return ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      item['image_url'],
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(
                    item['diagnosis'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(item['created_at'].toString()),
                  onTap: () {
                    /// ممكن تفتح التفاصيل
                    Get.back();
                    Get.dialog(
                      AiResultCard2(
                        diagnosis: item['diagnosis'],
                        onFindDoctor: () {},
                        onClose: () {
                          controller.closeResult();
                        },
                      ),
                    );
                  },
                );
              },
            );
          }),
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
                            onFindDoctor: () {},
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
