import 'dart:convert';
import 'package:caremate/data/model/pill_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const key = "pills";

  static Future save(List<PillModel> pills) async {
    final prefs = await SharedPreferences.getInstance();
    final data = jsonEncode(pills.map((e) => e.toJson()).toList());
    await prefs.setString(key, data);
  }

  static Future<List<PillModel>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(key);

    if (data == null) return [];

    final decoded = jsonDecode(data) as List;
    return decoded.map((e) => PillModel.fromJson(e)).toList();
  }
}
