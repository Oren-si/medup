import 'package:flutter/material.dart';

class ClinicianEducationScreen extends StatelessWidget {
  const ClinicianEducationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF121212),
      body: Center(
        child: Text(
          "Clinician Education",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
