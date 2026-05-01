// class DoctorModel {
//   final int userId;
//   final String name;
//   final String specialty;
//   final String clinic;
//   final double rating;
//   final bool isAvailable;
//   final String? image;

//   DoctorModel({
//     required this.userId,
//     required this.name,
//     required this.specialty,
//     required this.clinic,
//     required this.rating,
//     required this.isAvailable,
//     this.image,
//   });

//   factory DoctorModel.fromJson(Map<String, dynamic> json) {
//     return DoctorModel(
//       userId: json['user_id'],
//       name: json['full_name'] ?? "",
//       specialty: json['speciality'] ?? "",
//       clinic: json['clinic_name'] ?? "",
//       rating: (json['rating'] ?? 0).toDouble(),
//       isAvailable: json['is_available'] ?? true,
//       image: json['profile_picture'],
//     );
//   }
// }
// class DoctorModel {
//   final String userId; // 👈 بدل int
//   final String name;
//   final String specialty;
//   final String clinic;
//   final double rating;
//   final bool isAvailable;
//   final String? image;

//   DoctorModel({
//     required this.userId,
//     required this.name,
//     required this.specialty,
//     required this.clinic,
//     required this.rating,
//     required this.isAvailable,
//     this.image,
//   });

//   factory DoctorModel.fromJson(Map<String, dynamic> json) {
//     return DoctorModel(
//       userId: json['user_id'].toString(),
//       name: json['full_name'] ?? "",
//       specialty: json['speciality'] ?? "",
//       clinic: json['clinic_name'] ?? "",
//       rating: (json['rating'] ?? 0).toDouble(),
//       isAvailable: json['is_available'] ?? true,
//       image: json['profile_picture'],
//     );
//   }
// }

class DoctorModel {
  final String userId;
  final String name;
  final String specialty;
  final String clinic;
  final double rating;
  final bool isAvailable;
  final String? image;
  final int yearsOfExperience; // ← أضيف دي

  DoctorModel({
    required this.userId,
    required this.name,
    required this.specialty,
    required this.clinic,
    required this.rating,
    required this.isAvailable,
    this.image,
    required this.yearsOfExperience, // ← أضيف دي
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      userId: json['user_id'].toString(),
      name: json['full_name'] ?? "",
      specialty: json['specialty'] ?? "",
      clinic: json['clinic_name'] ?? "",
      rating: (json['rating'] ?? 0).toDouble(),
      isAvailable: json['is_available'] ?? true,
      image: json['profile_picture'],
      yearsOfExperience: json['years_of_experience'] ?? 0,
    );
  }
}
