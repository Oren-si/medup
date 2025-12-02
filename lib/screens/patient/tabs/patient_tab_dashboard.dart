import 'package:flutter/material.dart';

import '../../../models/patient.dart';

class PatientDashboardTab extends StatelessWidget {
  final Patient patient;

  const PatientDashboardTab({super.key, required this.patient});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF121212),
      padding: const EdgeInsets.all(16),
      child: ListView(
        children: [
          _greetingCard(),
          const SizedBox(height: 16),
          _artSummaryCard(),
          const SizedBox(height: 16),
          _labSummaryCard(),
          const SizedBox(height: 16),
          _nextAppointmentCard(),
        ],
      ),
    );
  }

  Widget _greetingCard() {
    return Card(
      color: const Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          "Hi ${patient.fullName},\nKeep taking your ARVs every day.",
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _artSummaryCard() {
    return Card(
      color: const Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "ART Summary",
              style: TextStyle(
                color: Colors.tealAccent,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            _row("ART Number", patient.artNumber),
            _row("Status", patient.artStatus),
            _row("Treatment Line", patient.treatmentLine),
            _row("Regimen", patient.arvRegimen ?? "Not set"),
            _row("ART Start Date", patient.artStartDate),
          ],
        ),
      ),
    );
  }

  Widget _labSummaryCard() {
    if (patient.labs.isEmpty) {
      return Card(
        color: const Color(0xFF1E1E1E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: const Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            "No lab results yet.\nYour clinician will update your Viral Load and CD4 results here.",
            style: TextStyle(color: Colors.white70),
          ),
        ),
      );
    }

    final latest = patient.labs.reduce(
      (a, b) => a.date.isAfter(b.date) ? a : b,
    );

    String vlStatus = "Unknown";
    if (latest.viralLoad != null) {
      vlStatus = latest.viralLoad! >= 1000 ? "High Viral Load" : "Suppressed";
    }

    return Card(
      color: const Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Latest Lab Results",
              style: TextStyle(
                  color: Colors.tealAccent,
                  fontSize: 16,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _row("Date", latest.date.toString().split(" ").first),
            _row("Viral Load", latest.viralLoad?.toString() ?? "Not done"),
            _row("VL Status", vlStatus),
            _row("CD4", latest.cd4Count?.toString() ?? "Not done"),
          ],
        ),
      ),
    );
  }

  Widget _nextAppointmentCard() {
    return Card(
      color: const Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Next Appointment",
              style: TextStyle(
                  color: Colors.tealAccent,
                  fontSize: 16,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              patient.nextAppointment ?? "Not set",
              style: const TextStyle(color: Colors.white, fontSize: 15),
            ),
            const SizedBox(height: 6),
            const Text(
              "Please attend your appointment on time and bring your ART card.",
              style: TextStyle(color: Colors.white70, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(color: Colors.white70, fontSize: 13)),
          Text(value,
              style: const TextStyle(color: Colors.white, fontSize: 13)),
        ],
      ),
    );
  }
}
