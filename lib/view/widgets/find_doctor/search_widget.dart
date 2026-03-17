// import 'package:flutter/material.dart';

// class DoctorSearchBar extends StatelessWidget {
//   final Function(String) onChanged;
//   const DoctorSearchBar({super.key, required this.onChanged});

//   @override
//   Widget build(BuildContext context) {
//     return TextField(
//       onChanged: onChanged,
//       decoration: InputDecoration(
//         hintText: "Search doctor, specialty, hospital",
//         prefixIcon: const Icon(Icons.search),
//         filled: true,
//         fillColor: Colors.white,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(14),
//           borderSide: BorderSide.none,
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

class DoctorSearchBar extends StatelessWidget {
  final Function(String) onChanged;

  const DoctorSearchBar({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(blurRadius: 12, color: Colors.black.withOpacity(.05)),
        ],
      ),
      child: TextField(
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: "Search doctor, specialty, hospital",
          prefixIcon: const Icon(Icons.search),

          filled: true,
          fillColor: Colors.white,

          contentPadding: const EdgeInsets.symmetric(vertical: 14),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
