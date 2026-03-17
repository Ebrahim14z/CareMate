import 'package:get/get.dart';

class MedicineController extends GetxController {
  // الفلتر المختار
  RxString selectedFilter = "Every day".obs;

  // لستة الأدوية كلها
  RxList<Map<String, dynamic>> medicines = <Map<String, dynamic>>[].obs;

  // دالة تغيير الفلتر
  void changeFilter(String filter) {
    selectedFilter.value = filter;
  }

  // فلترة حسب الفلتر المختار
  List<Map<String, dynamic>> get filteredMedicines =>
      medicines.where((m) => m["repeat"] == selectedFilter.value).toList();
}
