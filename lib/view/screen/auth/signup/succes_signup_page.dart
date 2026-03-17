// import 'package:caremate/controller/success_reset_pass_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class SuccesSignupPage extends StatelessWidget {
//   const SuccesSignupPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.symmetric(horizontal: 25),
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xFFEFF6FF), Colors.white],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             // ---- SUCCESS ICON ----
//             Container(
//               height: 120,
//               width: 120,
//               decoration: BoxDecoration(
//                 color: Colors.blue.shade100,
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(
//                 Icons.check_rounded,
//                 size: 70,
//                 color: Colors.blue.shade700,
//               ),
//             ),

//             const SizedBox(height: 30),

//             const Text(
//               "Congratulation ",
//               style: TextStyle(fontSize: 16, color: Colors.black54),
//             ),

//             const SizedBox(height: 5),

//             const Text(
//               "Now you have an account",
//               style: TextStyle(
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//                 color: Color.fromARGB(255, 0, 97, 204),
//               ),
//             ),

//             const SizedBox(height: 40),

//             GestureDetector(
//               onTap: () {
//                 Get.offNamed("/hompepage");
//               },
//               child: Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.symmetric(vertical: 14),
//                 decoration: BoxDecoration(
//                   color: Color.fromARGB(255, 0, 94, 204),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: const Center(
//                   child: Text(
//                     "Continue",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SuccesSignupPage extends StatefulWidget {
  const SuccesSignupPage({super.key});

  @override
  State<SuccesSignupPage> createState() => _SuccesSignupPageState();
}

class _SuccesSignupPageState extends State<SuccesSignupPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    );

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void goToHome() {
    Get.offAllNamed("/homepage");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 25),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFEFF6FF), Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ✅ Success Icon Animation
              ScaleTransition(
                scale: _scaleAnimation,
                child: Container(
                  height: 120,
                  width: 120,
                  decoration: BoxDecoration(
                    color: Colors.blue.shade100,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check_circle,
                    size: 70,
                    color: Colors.blue.shade700,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              SlideTransition(
                position: _slideAnimation,
                child: const Text(
                  "Congratulations 🎉",
                  style: TextStyle(fontSize: 18, color: Colors.black54),
                ),
              ),

              const SizedBox(height: 5),

              SlideTransition(
                position: _slideAnimation,
                child: const Text(
                  "Your account has been created successfully",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0061CC),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              SlideTransition(
                position: _slideAnimation,
                child: GestureDetector(
                  onTap: goToHome,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF005ECC),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Text(
                        "Go to Home",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
