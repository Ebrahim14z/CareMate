import 'package:flutter/material.dart';

class CustomTitle extends StatelessWidget {
  final String title;
  CustomTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
      textAlign: TextAlign.center,
    );
  }
}
