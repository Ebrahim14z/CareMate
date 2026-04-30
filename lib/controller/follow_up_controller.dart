import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class FollowUpController extends GetxController {
  final supabase = Supabase.instance.client;

  RxBool isLoading = false.obs;
  RxList followUps = [].obs;

  final user = Supabase.instance.client.auth.currentUser;

  @override
  void onInit() {
    super.onInit();
    fetchFollowUps();
  }

  // ==========================
  // 📥 Fetch Follow Ups
  // ==========================
  // Future<void> fetchFollowUps() async {
  //   try {
  //     isLoading.value = true;

  //     print("🔥 FETCH STARTED");

  //     final response = await supabase
  //         .from('follow_up_requests')
  //         .select('''
  //     *,
  //     follow_up_questions!follow_up_questions_request_id_fkey(*)
  //   ''')
  //         .eq('patient_id', user!.id)
  //         .order('created_at', ascending: false);

  //     followUps.value = response;
  //   } catch (e) {
  //     print("🔥 ERROR: $e");
  //     Get.snackbar("Error", "Failed to load follow-ups");
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }
  Future<void> fetchFollowUps() async {
    try {
      isLoading.value = true;

      // جيب الـ follow_up_requests الأول
      final requestsResponse = await supabase
          .from('follow_up_requests')
          .select('*')
          .eq('patient_id', user!.id)
          .order('created_at', ascending: false);

      print("=== REQUESTS: $requestsResponse ===");

      // جيب الأسئلة لكل request بشكل منفصل
      List finalList = [];
      for (final request in requestsResponse) {
        final questions = await supabase
            .from('follow_up_questions')
            .select('*')
            .eq('request_id', request['id']);

        print("=== QUESTIONS FOR ${request['id']}: $questions ===");

        finalList.add({...request, 'follow_up_questions': questions});
      }

      followUps.value = finalList;
    } catch (e) {
      print("🔥 ERROR: $e");
      Get.snackbar("Error", "Failed to load follow-ups");
    } finally {
      isLoading.value = false;
    }
  }

  // ==========================
  // 📝 Submit Answer
  // ==========================
  Future<void> submitAnswer({
    required String requestId,
    required String questionId,
    required String answer,
  }) async {
    try {
      await supabase.from('follow_up_answers').insert({
        'request_id': requestId,
        'question_id': questionId,
        'patient_id': user!.id,
        'answer': answer,
      });

      Get.snackbar("Success", "Answer submitted");
    } catch (e) {
      Get.snackbar("Error", "Failed to submit answer");
    }
  }
}
