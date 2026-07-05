import 'dart:io';

import 'package:alarm/alarm.dart';
import 'package:caremate/controller/auth_controller.dart';
import 'package:caremate/controller/find_doctor_controller.dart';
import 'package:caremate/controller/notification_controller.dart';
import 'package:caremate/controller/pill_controller.dart';
import 'package:caremate/core/services/deep_link_service.dart';
import 'package:caremate/core/services/notification_service.dart';
import 'package:caremate/core/services/services.dart';
import 'package:caremate/data/model/pill_model.dart';
import 'package:caremate/http_override.dart';
import 'package:caremate/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'core/services/auth_listener.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://wprkehulgnwarophsrav.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6IndwcmtlaHVsZ253YXJvcGhzcmF2Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzA0MDUxOTQsImV4cCI6MjA4NTk4MTE5NH0.4JdbliD_2WUKjduoFU9A-Wu-nM0WqBOeIe_Tgb9AExY',
  );
  // DeepLinkService.init();
  // AuthListener.start();
  // Supabase.instance.client.auth.onAuthStateChange.listen((data) {
  //   if (data.event == AuthChangeEvent.passwordRecovery) {
  //     Get.offAllNamed("/resetPassword");
  //   }
  // });
  Supabase.instance.client.auth.onAuthStateChange.listen((data) {
    print("EVENT => ${data.event}");
  });
  HttpOverrides.global = MyHttpOverrides();

  await Hive.initFlutter();
  Hive.registerAdapter(PillModelAdapter());
  await Hive.openBox<PillModel>('pillsBox');
  final controller = Get.put(PillController());
  // final controller1 = Get.put(FindDoctorController());
  tz.initializeTimeZones();
  tz.setLocalLocation(tz.getLocation('Africa/Cairo'));
  await NotificationService.init();

  await NotificationService.requestPermission();
  await Alarm.init();
  Get.put(PillController());
  Get.put(NotificationController(), permanent: true);
  await intialservices();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      defaultTransition: Transition.cupertino,
      transitionDuration: const Duration(milliseconds: 350),
      debugShowCheckedModeBanner: false,
      getPages: routes,
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blue,
      ),

      // darkTheme: ThemeData(brightness: Brightness.dark),
      themeMode: ThemeMode.system,
    );
  }
}
