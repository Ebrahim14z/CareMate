import 'dart:convert';
import 'dart:io';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class XrayController extends GetxController {
  final ImagePicker _picker = ImagePicker();
  final supabase = Supabase.instance.client;
  Rx<File?> selectedImage = Rx<File?>(null);
  RxBool isAnalyzed = false.obs;
  RxBool isLoading = false.obs;
  RxString diagnosisResult = ''.obs;
  RxList<Map<String, dynamic>> historyList = <Map<String, dynamic>>[].obs;

  Future<void> pickFromCamera() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
    );

    if (image != null) {
      selectedImage.value = File(image.path);
      isAnalyzed.value = false;
      diagnosisResult.value = '';
    }
  }

  Future<void> pickFromGallery() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (image != null) {
      selectedImage.value = File(image.path);
      isAnalyzed.value = false;
      diagnosisResult.value = '';
    }
  }

  Future<void> analyzeXray() async {
    if (selectedImage.value == null) {
      Get.snackbar("Error", "Please select an image first");
      return;
    }

    try {
      isLoading.value = true;

      await sendXray(selectedImage.value!);

      isAnalyzed.value = true;
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> sendXray(File imageFile) async {
    final uri = Uri.parse(
      "https://ahmedsharaf-1-medical-chat-api.hf.space/diagnose",
    );

    var request = http.MultipartRequest("POST", uri);

    request.files.add(
      await http.MultipartFile.fromPath("file", imageFile.path),
    );

    var response = await request.send().timeout(const Duration(seconds: 180));

    if (response.statusCode == 200) {
      final responseBody = await response.stream.bytesToString();
      final data = jsonDecode(responseBody);

      diagnosisResult.value = data["diagnosis"];
    } else {
      throw Exception("Server error: ${response.statusCode}");
    }
  }

  Future<void> handleAnalyzeClick() async {
    if (isLoading.value) return;

    await analyzeXray();
  }

  Future<void> saveResult() async {
    if (selectedImage.value == null || diagnosisResult.value.isEmpty) {
      Get.snackbar("Error", "Analyze image first");
      return;
    }

    try {
      isLoading.value = true;

      final imageUrl = await uploadImageToStorage(selectedImage.value!);

      await saveResultToSupabase(diagnosisResult.value, imageUrl);

      Get.snackbar("Success", "Saved successfully ✅");

      deleteImage();
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // Future<String> uploadImageToStorage(File imageFile) async {
  //   final userId = supabase.auth.currentUser!.id;

  //   final fileName = "xray_${DateTime.now().millisecondsSinceEpoch}.jpg";
  //   final path = "$userId/$fileName"; // 👈 تنظيم الصور لكل يوزر

  //   await supabase.storage.from('xrays').upload(path, imageFile);

  //   final imageUrl = supabase.storage.from('xrays').getPublicUrl(path);

  //   return imageUrl;
  // }

  Future<String> uploadImageToStorage(File imageFile) async {
    final userId = supabase.auth.currentUser!.id;

    final fileName = "xray_${DateTime.now().millisecondsSinceEpoch}.jpg";
    final path = "$userId/$fileName";

    final bytes = await imageFile.readAsBytes();

    await supabase.storage
        .from('xrays')
        .uploadBinary(
          path,
          bytes,
          fileOptions: const FileOptions(contentType: 'image/jpeg'),
        );

    final imageUrl = supabase.storage.from('xrays').getPublicUrl(path);

    return imageUrl;
  }

  Future<void> saveResultToSupabase(String diagnosis, String imageUrl) async {
    final userId = supabase.auth.currentUser!.id;

    await supabase.from('xray_history').insert({
      'user_id': userId,
      'image_url': imageUrl,
      'diagnosis': diagnosis,
    });
  }

  Future<void> fetchHistory() async {
    try {
      isLoading.value = true;

      final response = await supabase
          .from('xray_history')
          .select()
          .order('created_at', ascending: false);

      historyList.value = List<Map<String, dynamic>>.from(response);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    fetchHistory();
    super.onInit();
  }

  void closeResult() {
    Get.back();
  }

  void deleteImage() {
    selectedImage.value = null;
    isAnalyzed.value = false;
    diagnosisResult.value = '';
  }

  void goToFind_doctor() {
    Get.toNamed("/lab_test");
  }

  Future<void> deleteHistory(String id) async {
    await supabase.from("xray_history").delete().eq("id", id);
    // fetchHistory();
  }
}
