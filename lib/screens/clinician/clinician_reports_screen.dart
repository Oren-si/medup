import 'package:flutter/material.dart';

class ClinicianReportsScreen extends StatelessWidget {
  const ClinicianReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF121212),
      body: Center(
        child: Text(
          "Clinician Reports",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
