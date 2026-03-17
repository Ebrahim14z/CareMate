import 'package:flutter/material.dart';

// class CustomTextField extends StatelessWidget {
//   final String title;
//   final IconData icon;
//   final TextEditingController? controller;

//   final bool obscureText;
//   final TextInputType keyboardType;
//   final String? Function(String?)? validator;
//   final VoidCallback? onTapIcon;

//   const CustomTextField({
//     super.key,
//     required this.title,
//     required this.icon,
//     this.controller,
//     this.obscureText = false,
//     this.keyboardType = TextInputType.text,
//     this.validator,
//     this.onTapIcon,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 8,
//             offset: const Offset(0, 3),
//           ),
//         ],
//       ),
//       child: TextFormField(
//         controller: controller,
//         obscureText: obscureText,
//         keyboardType: keyboardType,
//         validator: validator,
//         decoration: InputDecoration(
//           hintText: title,
//           hintStyle: const TextStyle(
//             fontSize: 15,
//             color: Color.fromARGB(255, 69, 68, 68),
//           ),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(20),
//             borderSide: BorderSide.none,
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(20),
//             borderSide: const BorderSide(color: Colors.blue, width: 1.5),
//           ),
//           prefixIcon: Icon(icon),
//           suffixIcon: onTapIcon != null
//               ? IconButton(
//                   icon: Icon(
//                     obscureText ? Icons.visibility_off : Icons.visibility,
//                   ),
//                   onPressed: onTapIcon,
//                 )
//               : null,
//         ),
//       ),
//     );
//   }
// }

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String title;
  final IconData icon;
  final bool obscureText;
  final void Function()? onTapIcon;
  final String? Function(String?)? validator;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.title,
    required this.icon,
    this.obscureText = false,
    this.onTapIcon,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      validator: validator,
      decoration: InputDecoration(
        hintText: title,
        prefixIcon: Icon(icon),
        suffixIcon: onTapIcon != null
            ? IconButton(
                icon: Icon(
                  obscureText ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: onTapIcon,
              )
            : null,
        filled: true,
        fillColor: Colors.grey.shade200,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
