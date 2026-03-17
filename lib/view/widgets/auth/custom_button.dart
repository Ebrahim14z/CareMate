import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';

// class CustomButton_auth extends StatelessWidget {
//   final String title;
//   final VoidCallback? onPressed;
//   CustomButton_auth({super.key, required this.title, required this.onPressed});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 50,
//       width: 100,
//       child: MaterialButton(
//         onPressed: onPressed,
//         elevation: 0,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(12),
//           side: const BorderSide(color: Colors.white, width: 2),
//         ),
//         color: const Color.fromARGB(255, 21, 129, 223),
//         child: Text(title, style: TextStyle(fontSize: 18, color: Colors.white)),
//       ),
//     );
//   }
// }

class CustomButton_auth extends StatelessWidget {
  final String? title;
  final Widget? child;
  final VoidCallback? onPressed;

  const CustomButton_auth({
    super.key,
    this.title,
    this.child,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      width: double.infinity,
      child: MaterialButton(
        onPressed: onPressed,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: Colors.white, width: 2),
        ),
        color: const Color.fromARGB(255, 21, 129, 223),
        child:
            child ??
            Text(
              title ?? "",
              style: const TextStyle(fontSize: 18, color: Colors.white),
            ),
      ),
    );
  }
}
