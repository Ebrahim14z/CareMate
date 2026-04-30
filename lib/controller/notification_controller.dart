// import 'package:get/get.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class NotificationController extends GetxController {
//   final supabase = Supabase.instance.client;

//   bool isLoading = false;
//   List notifications = [];

//   final user = Supabase.instance.client.auth.currentUser;

//   @override
//   void onInit() {
//     fetchNotifications();
//     super.onInit();
//   }

//   Future<void> fetchNotifications() async {
//     try {
//       isLoading = true;
//       update();

//       final response = await supabase
//           .from('notifications')
//           .select()
//           .eq('user_id', user!.id)
//           .order('created_at', ascending: false);

//       notifications = response;
//     } catch (e) {
//       print("Error fetching notifications: $e");
//     } finally {
//       isLoading = false;
//       update();
//     }
//   }

//   Future<void> markAsRead(String id) async {
//     await supabase.from('notifications').update({'is_read': true}).eq('id', id);

//     fetchNotifications();
//   }

//   void listenToNotifications() {
//     supabase
//         .channel('notifications')
//         .onPostgresChanges(
//           event: PostgresChangeEvent.insert,
//           schema: 'public',
//           table: 'notifications',
//           callback: (payload) {
//             if (payload.newRecord['user_id'] == user!.id) {
//               notifications.insert(0, payload.newRecord);
//             }
//           },
//         )
//         .subscribe();
//   }

//   int get unreadCount =>
//       notifications.where((n) => n['is_read'] == false).length;
// }

import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class NotificationController extends GetxController {
  final supabase = Supabase.instance.client;

  RxBool isLoading = false.obs;
  RxList notifications = [].obs;

  User? get user => supabase.auth.currentUser;

  @override
  void onInit() {
    super.onInit();

    if (user != null) {
      fetchNotifications();
      listenToNotifications();
    }
  }

  Future<void> fetchNotifications() async {
    if (user == null) return;

    try {
      isLoading.value = true;

      final response = await supabase
          .from('notifications')
          .select()
          .eq('user_id', user!.id)
          .order('created_at', ascending: false);

      notifications.value = response;
    } catch (e) {
      print("Error fetching notifications: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> markAsRead(String id) async {
    if (user == null) return;

    await supabase.from('notifications').update({'is_read': true}).eq('id', id);

    await fetchNotifications();
  }

  void listenToNotifications() {
    if (user == null) return;

    supabase
        .channel('notifications_channel')
        .onPostgresChanges(
          event: PostgresChangeEvent.insert,
          schema: 'public',
          table: 'notifications',
          callback: (payload) {
            if (payload.newRecord['user_id'] == user!.id) {
              notifications.insert(0, payload.newRecord);
            }
          },
        )
        .subscribe();
  }

  @override
  void onClose() {
    supabase.removeAllChannels();
    super.onClose();
  }

  int get unreadCount =>
      notifications.where((n) => n['is_read'] == false).length;
}
