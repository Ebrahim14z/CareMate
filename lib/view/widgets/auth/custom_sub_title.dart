import 'package:flutter/material.dart';

class CustomSubTitle extends StatelessWidget {
  final String sub_title;
  CustomSubTitle({super.key, required this.sub_title});

  @override
  Widget build(BuildContext context) {
    return Text(
      sub_title,
      style: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.bold,
        color: const Color.fromARGB(255, 68, 68, 68),
      ),
      textAlign: TextAlign.center,
    );
  }
}
