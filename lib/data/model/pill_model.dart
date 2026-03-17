import 'package:hive/hive.dart';

part 'pill_model.g.dart';

@HiveType(typeId: 0)
class PillModel {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  DateTime time;

  @HiveField(3)
  DateTime date;

  @HiveField(4)
  bool taken;

  PillModel({
    required this.id,
    required this.name,
    required this.time,
    required this.date,
    this.taken = false,
  });
  factory PillModel.fromJson(Map<String, dynamic> json) {
    return PillModel(
      id: json["id"] ?? "",
      name: json["name"] ?? "",
      time: json["time"] != null
          ? DateTime.parse(json["time"])
          : DateTime.now(),
      date: json["date"] != null
          ? DateTime.parse(json["date"])
          : DateTime.now(),
      taken: json["taken"] ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "time": time.toIso8601String(),
    "date": date.toIso8601String(),
    "taken": taken,
  };
}
