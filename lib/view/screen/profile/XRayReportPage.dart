import 'package:flutter/material.dart';

class XRayReportsPage extends StatelessWidget {
  const XRayReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("X-Ray Reports")),
      body: const Center(child: Text("User X-Ray Reports Here")),
    );
  }
}
