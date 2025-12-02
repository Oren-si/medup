import 'package:flutter/material.dart';

class EditClinicianScreen extends StatelessWidget {
  const EditClinicianScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF121212),
      body: Center(
        child: Text(
          "Edit Clinician Profile",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
