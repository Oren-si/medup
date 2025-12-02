import 'package:flutter/material.dart';

import '../../../models/patient.dart';
import '../../../models/patient_pharmacy.dart';

class PatientPharmacyTab extends StatelessWidget {
  final Patient patient;

  const PatientPharmacyTab({super.key, required this.patient});

  @override
  Widget build(BuildContext context) {
    final List<PatientPharmacy> records = patient.pharmacy;

    if (records.isEmpty) {
      return const _EmptyState(
        message:
            "No pharmacy pickups recorded yet.\nYour ARV collection dates will appear here.",
      );
    }

    return Container(
      color: const Color(0xFF121212),
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: records.length,
        itemBuilder: (context, index) {
          final r = records[index];
          return Card(
            color: const Color(0xFF1E1E1E),
            margin: const EdgeInsets.only(bottom: 10),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              title: Text(
                r.pickupDate.toString().split(" ").first,
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  _line("Regimen", r.regimen),
                  _line("Days Dispensed", "${r.daysDispensed} days"),
                  _line(
                    "Next Pickup",
                    r.nextPickupDate != null
                        ? r.nextPickupDate.toString().split(" ").first
                        : "-",
                  ),
                  if (r.adherenceNote != null && r.adherenceNote!.isNotEmpty)
                    _line("Note", r.adherenceNote!),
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
