// lib/screens/clinician/update_vitals_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/patient_provider.dart';
import '../../models/patient_vitals.dart';

class UpdateVitalsScreen extends StatefulWidget {
  final String patientId;

  const UpdateVitalsScreen({super.key, required this.patientId});

  @override
  State<UpdateVitalsScreen> createState() => _UpdateVitalsScreenState();
}

class _UpdateVitalsScreenState extends State<UpdateVitalsScreen> {
  final _formKey = GlobalKey<FormState>();

  double? weight;
  int? systolic;
  int? diastolic;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text("Update Vitals"),
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _input(
                label: "Weight (kg)",
                onSaved: (v) => weight = double.tryParse(v ?? "0"),
              ),

              const SizedBox(height: 16),

              _input(
                label: "Systolic BP",
                onSaved: (v) => systolic = int.tryParse(v ?? "0"),
              ),

              const SizedBox(height: 16),

              _input(
                label: "Diastolic BP",
                onSaved: (v) => diastolic = int.tryParse(v ?? "0"),
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: () => _saveVitals(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.tealAccent,
                  foregroundColor: Colors.black,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text("SAVE"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _input({required String label, required FormFieldSetter<String> onSaved}) {
    return TextFormField(
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: const Color(0xFF1E1E1E),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      keyboardType: TextInputType.number,
      onSaved: onSaved,
    );
  }

  void _saveVitals(BuildContext context) {
    _formKey.currentState!.save();

    String? bp;
    if (systolic != null || diastolic != null) {
      bp = "${systolic ?? 0}/${diastolic ?? 0}";
    }

    final vitals = PatientVitals(
      weightKg: weight,
      bloodPressure: bp,
      date: DateTime.now(),
    );

    Provider.of<PatientProvider>(context, listen: false)
        .addVitals(widget.patientId, vitals);

    Navigator.pop(context);
  }
}
