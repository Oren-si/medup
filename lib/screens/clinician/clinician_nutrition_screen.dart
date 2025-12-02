import 'package:flutter/material.dart';

class ClinicianNutritionScreen extends StatelessWidget {
  const ClinicianNutritionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF121212),
      body: Center(
        child: Text(
          "Clinician Nutrition Screen",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
