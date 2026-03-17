// import 'dart:io';
// import 'package:caremate/controller/lab_controller.dart';
// import 'package:caremate/core/constant/color.dart';
// import 'package:caremate/view/widgets/lab/hero_card.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class LabTest extends StatelessWidget {
//   LabTest({super.key});

//   final controller = Get.put(LabTestController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       endDrawer: Drawer(
//         child: SafeArea(
//           child: Obx(() {
//             if (controller.historyList.isEmpty) {
//               return const Center(child: Text("No history yet"));
//             }

//             return ListView.builder(
//               itemCount: controller.historyList.length,
//               itemBuilder: (context, index) {
//                 final item = controller.historyList[index];

//                 return ListTile(
//                   title: Text(
//                     item['diagnosis'],
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                   subtitle: Text(item['created_at'].toString()),

//                   /// 🔥 فتح التشخيص
//                   onTap: () {
//                     Get.back();

//                     Get.dialog(
//                       AlertDialog(
//                         title: Text("Diagnosis"),
//                         content: SingleChildScrollView(
//                           child: Text(item['diagnosis']),
//                         ),
//                         actions: [
//                           TextButton(
//                             onPressed: () => Get.back(),
//                             child: Text("Close"),
//                           ),
//                           TextButton(
//                             onPressed: () {
//                               controller.deleteHistory(item['id']);
//                               Get.back();
//                             },
//                             child: Text(
//                               "Delete",
//                               style: TextStyle(color: Colors.red),
//                             ),
//                           ),
//                         ],
//                       ),
//                     );
//                   },
//                 );
//               },
//             );
//           }),
//         ),
//       ),
//       appBar: AppBar(
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back),
//           onPressed: () => Get.back(),
//         ),
//         title: const Text(
//           "Lab analysis",
//           style: TextStyle(color: Colors.white),
//         ),
//         centerTitle: true,
//         backgroundColor: Colors.blue,
//       ),
//       body: Container(
//         color: AppColor.background1,
//         child: ListView(
//           children: [
//             SizedBox(height: 15),
//             HeroCard(),
//             SizedBox(height: 15),
//             Card(
//               margin: EdgeInsets.all(15),
//               elevation: 4,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(30),
//               ),
//               child: Column(
//                 children: [
//                   const SizedBox(height: 20),
//                   Container(
//                     padding: const EdgeInsets.all(18),
//                     decoration: BoxDecoration(
//                       color: Colors.blue.withOpacity(0.1),
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Icon(
//                       Icons.cloud_upload_outlined,
//                       size: 40,
//                       color: Colors.blue,
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//                   const Text(
//                     "Upload your lab test image",
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//                   ),
//                   const SizedBox(height: 6),
//                   Text(
//                     "PDF, JPG, PNG",
//                     style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
//                   ),
//                   const SizedBox(height: 18),
//                   OutlinedButton.icon(
//                     icon: Icon(Icons.upload_file, color: Colors.lightBlue),
//                     label: Text(
//                       "Upload Test",
//                       style: TextStyle(color: Colors.lightBlue),
//                     ),
//                     onPressed: () {
//                       Get.bottomSheet(
//                         Container(
//                           padding: EdgeInsets.all(20),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.vertical(
//                               top: Radius.circular(20),
//                             ),
//                           ),
//                           child: Column(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               ListTile(
//                                 leading: Icon(Icons.camera_alt),
//                                 title: Text("Take Photo"),
//                                 onTap: () {
//                                   controller.pickFromCamera();
//                                   Get.back();
//                                 },
//                               ),
//                               ListTile(
//                                 leading: Icon(Icons.image),
//                                 title: Text("Choose from Gallery"),
//                                 onTap: () {
//                                   controller.pickFromGallery();
//                                   Get.back();
//                                 },
//                               ),
//                             ],
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                   const SizedBox(height: 20),
//                 ],
//               ),
//             ),

//             Obx(() {
//               if (controller.selectedImage.value == null) {
//                 return SizedBox();
//               }

//               File file = controller.selectedImage.value!;
//               final fileName = file.path.split('/').last;

//               return Card(
//                 margin: EdgeInsets.all(15),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(30),
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.all(12),
//                   child: Row(
//                     children: [
//                       ClipRRect(
//                         borderRadius: BorderRadius.circular(12),
//                         child: Image.file(
//                           file,
//                           width: 70,
//                           height: 70,
//                           fit: BoxFit.cover,
//                         ),
//                       ),
//                       const SizedBox(width: 12),

//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               fileName,
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis,
//                               style: const TextStyle(
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                             const SizedBox(height: 6),
//                             const Text(
//                               "Ready for analysis",
//                               style: TextStyle(
//                                 fontSize: 12,
//                                 color: Colors.grey,
//                               ),
//                             ),
//                             const SizedBox(height: 10),

//                             Obx(
//                               () => controller.isLoading.value
//                                   ? Center(child: CircularProgressIndicator())
//                                   : SizedBox(
//                                       width: double.infinity,
//                                       child: ElevatedButton(
//                                         style: ElevatedButton.styleFrom(
//                                           shape: StadiumBorder(),
//                                           backgroundColor: Colors.blue,
//                                         ),
//                                         onPressed: controller.analyzeTest,
//                                         child: const Text(
//                                           "Analyze Test",
//                                           style: TextStyle(color: Colors.white),
//                                         ),
//                                       ),
//                                     ),
//                             ),
//                           ],
//                         ),
//                       ),

//                       IconButton(
//                         icon: const Icon(Icons.delete, color: Colors.red),
//                         onPressed: controller.deleteImage,
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             }),

//             Obx(() {
//               if (!controller.showResult.value) return SizedBox();

//               return Card(
//                 margin: EdgeInsets.all(15),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(30),
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.all(16),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         children: [
//                           const CircleAvatar(
//                             radius: 16,
//                             backgroundColor: Color(0xFFE8F5E9),
//                             child: Icon(
//                               Icons.check_circle,
//                               color: Colors.green,
//                               size: 20,
//                             ),
//                           ),
//                           const SizedBox(width: 10),
//                           const Text(
//                             "AI Diagnosis",
//                             style: TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           Spacer(),
//                           IconButton(
//                             icon: const Icon(Icons.delete, color: Colors.red),
//                             onPressed: controller.deleteImage,
//                           ),
//                         ],
//                       ),

//                       const SizedBox(height: 16),
//                       const Text(
//                         "Possible Condition:",
//                         style: TextStyle(fontSize: 13, color: Colors.grey),
//                       ),
//                       const SizedBox(height: 4),

//                       /// 🔥 diagnosis from API
//                       Obx(
//                         () => Text(
//                           controller.diagnosis.value,
//                           style: TextStyle(
//                             fontSize: 15,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.teal,
//                           ),
//                         ),
//                       ),

//                       const SizedBox(height: 16),

//                       Container(
//                         padding: const EdgeInsets.all(12),
//                         decoration: BoxDecoration(
//                           color: Colors.orange.withOpacity(0.1),
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: Row(
//                           children: const [
//                             Icon(
//                               Icons.warning_amber_rounded,
//                               color: Colors.orange,
//                             ),
//                             SizedBox(width: 10),
//                             Expanded(
//                               child: Text(
//                                 "This result is AI-based and not a final medical diagnosis.",
//                                 style: TextStyle(fontSize: 13),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       ElevatedButton.icon(
//                         icon: Icon(Icons.save),
//                         label: Text("Save Result"),
//                         onPressed: controller.saveDiagnosis,
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             }),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'dart:io';
import 'package:caremate/controller/lab_controller.dart';
import 'package:caremate/core/constant/color.dart';
import 'package:caremate/view/widgets/lab/hero_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LabTest extends StatelessWidget {
  LabTest({super.key});

  final controller = Get.put(LabTestController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                  title: Text(
                    item['diagnosis'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(item['created_at'].toString()),
                  onTap: () {
                    Get.back();

                    Get.dialog(
                      AlertDialog(
                        title: const Text("Diagnosis"),
                        content: SingleChildScrollView(
                          child: Text(item['diagnosis']),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Get.back(),
                            child: const Text("Close"),
                          ),
                          TextButton(
                            onPressed: () {
                              controller.deleteHistory(item['id']);
                              Get.back();
                            },
                            child: const Text(
                              "Delete",
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            );
          }),
        ),
      ),

      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          "Lab analysis",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      body: Container(
        color: AppColor.background1,
        child: ListView(
          children: [
            const SizedBox(height: 15),

            HeroCard(),

            const SizedBox(height: 20),

            /// Upload Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(26),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.06),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [Colors.blue.shade100, Colors.blue.shade50],
                      ),
                    ),
                    child: const Icon(
                      Icons.cloud_upload_rounded,
                      size: 40,
                      color: Color(0xff2563EB),
                    ),
                  ),

                  const SizedBox(height: 18),

                  const Text(
                    "Upload your lab test image",
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    "PDF, JPG, PNG",
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade500),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: 160,
                    height: 45,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xff2563EB)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      icon: const Icon(
                        Icons.upload_file,
                        color: Color(0xff2563EB),
                      ),
                      label: const Text(
                        "Upload Test",
                        style: TextStyle(
                          color: Color(0xff2563EB),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onPressed: () {
                        Get.bottomSheet(
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(25),
                              ),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ListTile(
                                  leading: const Icon(Icons.camera_alt),
                                  title: const Text("Take Photo"),
                                  onTap: () {
                                    controller.pickFromCamera();
                                    Get.back();
                                  },
                                ),
                                ListTile(
                                  leading: const Icon(Icons.image),
                                  title: const Text("Choose from Gallery"),
                                  onTap: () {
                                    controller.pickFromGallery();
                                    Get.back();
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            /// Selected Image
            Obx(() {
              if (controller.selectedImage.value == null) {
                return const SizedBox();
              }

              File file = controller.selectedImage.value!;
              final fileName = file.path.split('/').last;

              return Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(.05),
                      blurRadius: 18,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.file(
                            file,
                            width: 65,
                            height: 65,
                            fit: BoxFit.cover,
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                fileName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),

                              const SizedBox(height: 4),

                              Text(
                                "Ready for analysis",
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),

                        IconButton(
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.red,
                          ),
                          onPressed: controller.deleteImage,
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    Obx(
                      () => controller.isLoading.value
                          ? const CircularProgressIndicator()
                          : SizedBox(
                              width: double.infinity,
                              height: 46,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xff2563EB),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),
                                onPressed: controller.analyzeTest,
                                child: const Text(
                                  "Analyze Test",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                    ),
                  ],
                ),
              );
            }),

            /// Result Card
            Obx(() {
              if (!controller.showResult.value) return const SizedBox();

              return Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(.05),
                      blurRadius: 18,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        CircleAvatar(
                          radius: 16,
                          backgroundColor: Color(0xFFE8F5E9),
                          child: Icon(
                            Icons.check_circle,
                            color: Colors.green,
                            size: 20,
                          ),
                        ),

                        SizedBox(width: 10),

                        Text(
                          "AI Diagnosis",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    const Text(
                      "Possible Condition:",
                      style: TextStyle(fontSize: 13, color: Colors.grey),
                    ),

                    const SizedBox(height: 4),

                    Obx(
                      () => Text(
                        controller.diagnosis.value,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.teal,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.orange.withOpacity(.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.warning_amber_rounded,
                            color: Colors.orange,
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              "This result is AI-based and not a final medical diagnosis.",
                              style: TextStyle(fontSize: 13),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.save),
                        label: const Text("Save Result"),
                        onPressed: controller.saveDiagnosis,
                      ),
                    ),
                  ],
                ),
              );
            }),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
