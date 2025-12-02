import 'package:flutter/material.dart';

import '../../../models/patient.dart';
import '../../../models/patient_labs.dart';

class PatientLabsTab extends StatelessWidget {
  final Patient patient;

  const PatientLabsTab({super.key, required this.patient});

  @override
  Widget build(BuildContext context) {
    final List<PatientLabs> labs = patient.labs;

    if (labs.isEmpty) {
      return const _EmptyState(
        message:
            "No lab results yet.\nYour Viral Load and CD4 results will be displayed here once updated.",
      );
    }

    return Container(
      color: const Color(0xFF121212),
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: labs.length,
        itemBuilder: (context, index) {
          final l = labs[index];
          String vlStatus = "Unknown";
          if (l.viralLoad != null) {
            vlStatus = l.viralLoad! >= 1000 ? "High Viral Load" : "Suppressed";
          }

          return Card(
            color: const Color(0xFF1E1E1E),
            margin: const EdgeInsets.only(bottom: 10),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              title: Text(
                l.date.toString().split(" ").first,
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  _line("Viral Load",
                      l.viralLoad != null ? "${l.viralLoad} copies/mL" : "-"),
                  _line("VL Status", vlStatus),
                  _line(
                      "CD4",
                      l.cd4Count != null
                          ? "${l.cd4Count} cells/mm³"
                          : "-"),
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
