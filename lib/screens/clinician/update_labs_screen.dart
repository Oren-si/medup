// lib/screens/clinician/update_labs_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/patient_provider.dart';
import '../../models/patient_labs.dart';

class UpdateLabsScreen extends StatefulWidget {
  final String patientId;

  const UpdateLabsScreen({super.key, required this.patientId});

  @override
  State<UpdateLabsScreen> createState() => _UpdateLabsScreenState();
}

class _UpdateLabsScreenState extends State<UpdateLabsScreen> {
  final _formKey = GlobalKey<FormState>();

  int? cd4;
  int? viralLoad;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text("Update Labs (CD4 / VL)"),
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _input(
                label: "CD4 Count",
                onSaved: (v) => cd4 = int.tryParse(v ?? "0"),
              ),

              const SizedBox(height: 16),

              _input(
                label: "Viral Load",
                onSaved: (v) => viralLoad = int.tryParse(v ?? "0"),
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: () => _saveLabs(context),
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
      onSaved: onSaved,
    );
  }

  void _saveLabs(BuildContext context) {
    _formKey.currentState!.save();

    final lab = PatientLabs(
      cd4Count: cd4 ?? 0,
      viralLoad: viralLoad ?? 0,
      date: DateTime.now(),
    );

    Provider.of<PatientProvider>(context, listen: false)
        .addLabResults(widget.patientId, lab);

    Navigator.pop(context);
  }
}
