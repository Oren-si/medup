// lib/screens/clinician/update_pharmacy_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/patient_provider.dart';
import '../../models/patient_pharmacy.dart';

class UpdatePharmacyScreen extends StatefulWidget {
  final String patientId;

  const UpdatePharmacyScreen({super.key, required this.patientId});

  @override
  State<UpdatePharmacyScreen> createState() => _UpdatePharmacyScreenState();
}

class _UpdatePharmacyScreenState extends State<UpdatePharmacyScreen> {
  final _formKey = GlobalKey<FormState>();

  String? regimen;
  int? days;
  DateTime? nextPickup;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text("Update Pharmacy"),
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _input(
                label: "ARV Regimen",
                onSaved: (v) => regimen = v,
              ),

              const SizedBox(height: 16),

              _input(
                label: "Days of Drugs",
                onSaved: (v) => days = int.tryParse(v ?? "0"),
              ),

              const SizedBox(height: 16),

              ElevatedButton(
                onPressed: _pickNextPickup,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.tealAccent,
                  foregroundColor: Colors.black,
                ),
                child: Text(
                  nextPickup == null
                      ? "Select Next Pickup Date"
                      : "Next Pickup: ${nextPickup!.year}-${nextPickup!.month}-${nextPickup!.day}",
                ),
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: () => _savePharmacy(context),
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

  Future<void> _pickNextPickup() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2023),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() => nextPickup = picked);
    }
  }

  void _savePharmacy(BuildContext context) {
    _formKey.currentState!.save();

    final pharm = PatientPharmacy(
      regimen: regimen ?? "",
      daysDispensed: days ?? 0,
      nextPickupDate: nextPickup ?? DateTime.now(),
      pickupDate: DateTime.now(),
    );

    Provider.of<PatientProvider>(context, listen: false)
        .addPharmacyRecord(widget.patientId, pharm);

    Navigator.pop(context);
  }
}
