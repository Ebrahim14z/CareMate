// import 'dart:io';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';

// class LabTestController extends GetxController {
//   final ImagePicker _picker = ImagePicker();
//   Rx<File?> selectedImage = Rx<File?>(null);

//   RxBool showResult = false.obs;

//   void analyzeTest() {
//     showResult.value = true;
//   }

//   void deleteImage() {
//     selectedImage.value = null;
//     showResult.value = false;
//   }

//   Future<void> pickFromCamera() async {
//     final XFile? image = await _picker.pickImage(source: ImageSource.camera);
//     if (image != null) {
//       selectedImage.value = File(image.path);
//     }
//   }

//   Future<void> pickFromGallery() async {
//     final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
//     if (image != null) {
//       selectedImage.value = File(image.path);
//     }
//   }
// }
// import 'dart:io';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:dio/dio.dart' as dio;

// class LabTestController extends GetxController {
//   final ImagePicker _picker = ImagePicker();
//   // final dio.Dio dio = dio.Dio();

//   Rx<File?> selectedImage = Rx<File?>(null);
//   RxBool showResult = false.obs;
//   RxBool isLoading = false.obs;

//   RxString diagnosis = "".obs;
//   RxString recommendation = "".obs;

//   /// تحليل الصورة بالموديل
//   Future<void> analyzeTest() async {
//     if (selectedImage.value == null) return;

//     try {
//       final dioClient = dio.Dio();
//       final bytes = await File(selectedImage.value!.path).readAsBytes();
//       final formData = dio.FormData.fromMap({
//         "image": await dio.MultipartFile.fromBytes(
//           bytes,
//           filename: selectedImage.value!.path.split('/').last,
//         ),
//       });

//       final response = await dioClient.post(
//         "https://rae-procensure-unsuccessfully.ngrok-free.dev/analyze",
//         data: formData,
//       );

//       print("TYPE: ${response.data.runtimeType}");
//       print("DATA: ${response.data}");

//       /// 👇 هنا بنجيب التشخيص
//       diagnosis.value = response.data["prediction"].toString();

//       showResult.value = true;
//     } catch (e) {
//       Get.snackbar("Error", e.toString());
//     }
//   }

//   void deleteImage() {
//     selectedImage.value = null;
//     showResult.value = false;
//     diagnosis.value = "";
//     recommendation.value = "";
//   }

//   Future<void> pickFromCamera() async {
//     final XFile? image = await _picker.pickImage(source: ImageSource.camera);
//     if (image != null) {
//       selectedImage.value = File(image.path);
//     }
//   }

//   Future<void> pickFromGallery() async {
//     final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
//     if (image != null) {
//       selectedImage.value = File(image.path);
//     }
//   }
// }

// import 'dart:io';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:dio/dio.dart' as dio;
// import 'package:supabase_flutter/supabase_flutter.dart';

// class LabTestController extends GetxController {
//   final ImagePicker _picker = ImagePicker();

//   Rx<File?> selectedImage = Rx<File?>(null);
//   RxBool showResult = false.obs;
//   RxBool isLoading = false.obs;

//   RxString diagnosis = "".obs;
//   RxString recommendation = "".obs;

//   Future<void> analyzeTest() async {
//     if (selectedImage.value == null) return;

//     try {
//       isLoading.value = true;

//       final dioClient = dio.Dio();

//       final formData = dio.FormData.fromMap({
//         "file": await dio.MultipartFile.fromFile(
//           selectedImage.value!.path,
//           filename: selectedImage.value!.path.split('/').last,
//         ),
//       });

//       final response = await dioClient.post(
//         "https://omaraahmed-model.hf.space/analyze",
//         data: formData,
//       );

//       print("RESPONSE: ${response.data}");

//       /// الموديل بيرجع string
//       if (response.data is String) {
//         diagnosis.value = response.data;
//       } else if (response.data is Map) {
//         diagnosis.value = diagnosis.value =
//             response.data["analysis"]?.toString() ??
//             response.data["prediction"]?.toString() ??
//             "No diagnosis";
//       } else {
//         diagnosis.value = response.data.toString();
//       }

//       showResult.value = true;
//     } catch (e) {
//       print(e);
//       Get.snackbar("Error", "Model connection failed");
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   void deleteImage() {
//     selectedImage.value = null;
//     showResult.value = false;
//     diagnosis.value = "";
//     recommendation.value = "";
//   }

//   Future<void> pickFromCamera() async {
//     final XFile? image = await _picker.pickImage(source: ImageSource.camera);
//     if (image != null) {
//       selectedImage.value = File(image.path);
//     }
//   }

//   Future<void> pickFromGallery() async {
//     final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
//     if (image != null) {
//       selectedImage.value = File(image.path);
//     }
//   }

//   RxList historyList = [].obs;
//   final supabase = Supabase.instance.client;

//   Future<void> saveDiagnosis() async {
//     try {
//       final user = supabase.auth.currentUser;

//       await supabase.from("lab_history").insert({
//         "user_id": user!.id,
//         "diagnosis": diagnosis.value,
//       });

//       Get.snackbar("Saved", "Diagnosis saved successfully");
//       // fetchHistory();
//     } catch (e) {
//       Get.snackbar("Error", e.toString());
//     }
//   }

//   // Future<void> fetchHistory() async {
//   //   final user = supabase.auth.currentUser;

//   //   final response = await supabase
//   //       .from("lab_history")
//   //       .select()
//   //       .eq("user_id", user!.id)
//   //       .order("created_at", ascending: false);

//   //   historyList.value = response;
//   // }

//   /// ================= DELETE =================
//   Future<void> deleteHistory(String id) async {
//     await supabase.from("lab_history").delete().eq("id", id);
//     // fetchHistory();
//   }

//   @override
//   void onInit() {
//     // fetchHistory();
//     super.onInit();
//   }
// }

import 'dart:async';
import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:dio/dio.dart' as dio;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:path_provider/path_provider.dart';

class LabTestController extends GetxController {
  final ImagePicker _picker = ImagePicker();
  final dioClient = dio.Dio();

  Rx<File?> selectedImage = Rx<File?>(null);
  RxBool showResult = false.obs;
  RxBool isLoading = false.obs;

  RxString diagnosis = "".obs;
  RxList historyList = [].obs;

  final supabase = Supabase.instance.client;

  /// ================= ANALYZE TEST =================
  Future<void> analyzeTest() async {
    if (selectedImage.value == null) return;

    try {
      isLoading.value = true;
      showResult.value = false;
      diagnosis.value = "";

      /// 1️⃣ ابعت الصورة وخد job_id
      final formData = dio.FormData.fromMap({
        "file": await dio.MultipartFile.fromFile(
          selectedImage.value!.path,
          filename: selectedImage.value!.path.split('/').last,
        ),
      });

      final response = await dioClient.post(
        "https://omaraahmed-model.hf.space/analyze",
        data: formData,
      );

      final jobId = response.data["job_id"];
      print("JOB ID: $jobId");

      /// 2️⃣ polling لحد ما النتيجة تخلص
      await _pollResult(jobId);
    } catch (e) {
      print(e);
      Get.snackbar("Error", "Model connection failed");
    } finally {
      isLoading.value = false;
    }
  }

  /// ================= POLLING =================
  Future<void> _pollResult(String jobId) async {
    while (true) {
      await Future.delayed(const Duration(seconds: 2));

      final response = await dioClient.get(
        "https://omaraahmed-model.hf.space/result/$jobId",
      );

      print("RESULT: ${response.data}");

      if (response.data["status"] == "done") {
        final result = response.data["formatted_output"];

        diagnosis.value = extractDiagnosis(result);
        showResult.value = true;
        break;
      }
    }
  }

  /// ================= PICK IMAGE =================
  Future<void> pickFromCamera() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);

    if (image != null) {
      final appDir = await getApplicationDocumentsDirectory();

      final savedImage = await File(
        image.path,
      ).copy('${appDir.path}/${DateTime.now().millisecondsSinceEpoch}.jpg');

      selectedImage.value = savedImage;
    }
  }

  Future<void> pickFromGallery() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      final appDir = await getApplicationDocumentsDirectory();

      final savedImage = await File(
        image.path,
      ).copy('${appDir.path}/${DateTime.now().millisecondsSinceEpoch}.jpg');

      selectedImage.value = savedImage;
    }
  }

  void deleteImage() {
    selectedImage.value = null;
    showResult.value = false;
    diagnosis.value = "";
  }

  /// ================= SAVE =================
  // Future<void> saveDiagnosis() async {
  //   try {
  //     final user = supabase.auth.currentUser;

  //     await supabase.from("lab_history").insert({
  //       "user_id": user!.id,
  //       "diagnosis": diagnosis.value,
  //     });

  //     Get.snackbar("Saved", "Diagnosis saved successfully");
  //     // fetchHistory();
  //   } catch (e) {
  //     Get.snackbar("Error", e.toString());
  //   }
  // }

  Future<void> saveDiagnosis() async {
    try {
      final user = supabase.auth.currentUser;

      if (user == null) {
        Get.snackbar("Error", "User not found");
        return;
      }

      if (selectedImage.value == null) {
        Get.snackbar("Error", "No image selected");
        return;
      }

      final imageFile = selectedImage.value!;

      final exists = await imageFile.exists();

      print("PATH = ${imageFile.path}");
      print("EXISTS = $exists");

      if (!exists) {
        Get.snackbar("Error", "Image file not found");
        return;
      }

      final fileName =
          "${user.id}_${DateTime.now().millisecondsSinceEpoch}.jpg";

      await supabase.storage.from('lab-results').upload(fileName, imageFile);

      final imageUrl = supabase.storage
          .from('lab-results')
          .getPublicUrl(fileName);

      await supabase.from("lab_history").insert({
        "user_id": user.id,
        "diagnosis": diagnosis.value,
        "image_url": imageUrl,
      });
      await fetchHistory();
      Get.snackbar("Saved", "Diagnosis saved successfully");
    } catch (e) {
      print("SAVE ERROR = $e");
      Get.snackbar("Error", e.toString());
    }
  }

  Future<void> fetchHistory() async {
    final user = supabase.auth.currentUser;

    final response = await supabase
        .from("lab_history")
        .select()
        .eq("user_id", user!.id)
        .order("created_at", ascending: false);

    historyList.value = response;
  }

  /// ================= DELETE =================
  Future<void> deleteHistory(String id) async {
    await supabase.from("lab_history").delete().eq("id", id);
    // fetchHistory();
  }

  String extractDiagnosis(String text) {
    if (text.contains("Diagnosis:")) {
      String diag = text.split("Diagnosis:").last;

      if (diag.contains("This result is AI-based")) {
        diag = diag.split("This result is AI-based").first;
      }

      return diag.trim();
    }
    return text;
  }

  @override
  void onInit() {
    fetchHistory();
    super.onInit();
  }
}
