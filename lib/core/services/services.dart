import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyServices extends GetxService {
  late SharedPreferences sharedpreferance;
  // SharedPreferences? sharedpreferance;
  Future<MyServices> init() async {
    sharedpreferance = await SharedPreferences.getInstance();
    return this;
  }
}

intialservices() async {
  await Get.putAsync(() => MyServices().init());
}
