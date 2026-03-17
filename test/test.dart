import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class PageTest extends StatelessWidget {
  const PageTest({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Lottie.asset(
        'assets/lottie/doctor1.lottie',
        width: 250,
        height: 250,
        fit: BoxFit.contain,
      ),
    );
  }
}
