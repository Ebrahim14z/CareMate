import 'package:caremate/controller/homepage_controller.dart';
import 'package:caremate/core/services/notification_service.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../data/model/pill_model.dart';
import 'dart:async';

class PillController extends GetxController {
  RxList<PillModel> pills = <PillModel>[].obs;
  Rx<DateTime> selectedDate = DateTime.now().obs;

  final supabase = Supabase.instance.client;
  late Box<PillModel> box;

  @override
  void onInit() {
    super.onInit();

    box = Hive.box<PillModel>('pillsBox');
    pills.assignAll(box.values.toList());

    Future.microtask(() {
      restoreNotifications();
    });
  }

  /// ⭐ restore notifications بعد restart
  Future restoreNotifications() async {
    for (var pill in pills) {
      if (pill.taken) continue;

      DateTime scheduleTime = DateTime(
        pill.date.year,
        pill.date.month,
        pill.date.day,
        pill.time.hour,
        pill.time.minute,
      );

      if (scheduleTime.isAfter(DateTime.now())) {
        await NotificationService.schedule(
          id: pill.id,
          title: "ميعاد الدوا 💊",
          body: pill.name,
          dateTime: scheduleTime,
        );
      }
    }
  }

  /// ⭐ add pill
  Future add(String name, DateTime time) async {
    final pill = PillModel(
      id: const Uuid().v4(),
      name: name,
      time: time,
      date: DateTime(
        selectedDate.value.year,
        selectedDate.value.month,
        selectedDate.value.day,
      ),
    );

    /// ✅ save local (Hive)
    await box.put(pill.id, pill);
    pills.add(pill);

    /// ✅ save Supabase
    await supabase.from('pills').insert({
      'id': pill.id,
      'name': pill.name,
      'time':
          "${pill.time.hour.toString().padLeft(2, '0')}:${pill.time.minute.toString().padLeft(2, '0')}:00",
      'user_id': supabase.auth.currentUser?.id, // ← السطر ده بس المفقود
    });

    /// 🔥 notification
    DateTime finalDate = DateTime(
      selectedDate.value.year,
      selectedDate.value.month,
      selectedDate.value.day,
      time.hour,
      time.minute,
      0,
    );

    if (finalDate.isBefore(DateTime.now())) {
      print("Time is in the past ❌");
      return;
    }
    print("NOW: ${DateTime.now()}");
    print("SELECTED DATE: ${selectedDate.value}");
    print("TIME: $time");
    print("FINAL DATE: $finalDate");
    await NotificationService.schedule(
      id: pill.id,
      title: "Medicine Reminder 💊",
      body: pill.name,
      dateTime: finalDate,
    );
    Get.find<HomeController>().fetchNextMedicine();
  }

  /// ⭐ delete pill
  Future delete(String id) async {
    await NotificationService.cancel(id);

    await box.delete(id);
    pills.removeWhere((e) => e.id == id);

    await supabase.from('pills').delete().eq('id', id);
    Get.find<HomeController>().fetchNextMedicine();
  }

  /// ⭐ toggle taken
  Future toggle(String id) async {
    final pill = pills.firstWhere((e) => e.id == id);
    pill.taken = !pill.taken;

    /// cancel notification لو اتاخد
    if (pill.taken) {
      await NotificationService.cancel(id);
    }

    await box.put(id, pill);
    pills.refresh();

    await supabase.from('pills').update({'taken': pill.taken}).eq('id', id);
  }

  /// ⭐ update pill
  Future updatee(String id, String name, DateTime time) async {
    final pill = pills.firstWhere((e) => e.id == id);

    pill.name = name;
    pill.time = time;

    await box.put(id, pill);
    pills.refresh();

    /// cancel القديم واعمل schedule جديد
    await NotificationService.cancel(id);

    DateTime scheduleTime = DateTime(
      pill.date.year,
      pill.date.month,
      pill.date.day,
      pill.time.hour,
      pill.time.minute,
    );

    if (!pill.taken && scheduleTime.isAfter(DateTime.now())) {
      await NotificationService.schedule(
        id: pill.id,
        title: "ميعاد الدوا 💊",
        body: pill.name,
        dateTime: scheduleTime,
      );
    }

    await supabase
        .from('pills')
        .update({'name': name, 'time': time.toIso8601String()})
        .eq('id', id);
  }
}
