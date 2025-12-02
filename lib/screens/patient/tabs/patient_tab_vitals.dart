import 'package:flutter/material.dart';

import '../../../models/patient.dart';
import '../../../models/patient_vitals.dart';

class PatientVitalsTab extends StatelessWidget {
  final Patient patient;

  const PatientVitalsTab({super.key, required this.patient});

  @override
  Widget build(BuildContext context) {
    final List<PatientVitals> vitals = patient.vitals;

    if (vitals.isEmpty) {
      return const _EmptyState(
        message:
            "No vitals recorded yet.\nYour clinician will capture your weight, BP and temperature here.",
      );
    }

    return Container(
      color: const Color(0xFF121212),
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: vitals.length,
        itemBuilder: (context, index) {
          final v = vitals[index];
          return Card(
            color: const Color(0xFF1E1E1E),
            margin: const EdgeInsets.only(bottom: 10),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              title: Text(
                v.date.toString().split(" ").first,
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  _line("Weight", v.weightKg != null ? "${v.weightKg} kg" : "-"),
                  _line("Height", v.heightCm != null ? "${v.heightCm} cm" : "-"),
                  _line("BP", v.bloodPressure ?? "-"),
                  _line("Pulse", v.pulse != null ? "${v.pulse} bpm" : "-"),
                  _line("Temp", v.temperature != null ? "${v.temperature} °C" : "-"),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _line(String label, String value) {
    return Text(
      "$label: $value",
      style: const TextStyle(color: Colors.white70, fontSize: 13),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final String message;
  const _EmptyState({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF121212),
      child: Center(
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white70, fontSize: 14),
        ),
      ),
    );
  }
}
