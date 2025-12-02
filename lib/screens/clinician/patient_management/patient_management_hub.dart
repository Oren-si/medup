import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/patient_provider.dart';
import '../../../models/patient.dart';

// Update screens – corrected paths
import '../update_vitals_screen.dart';
import '../update_labs_screen.dart';
import '../update_pharmacy_screen.dart';

// Chat tab – corrected path
import '../tabs/clinician_messages_tab.dart';

class PatientManagementHub extends StatelessWidget {
  static const routeName = "/patient-manage";

  final String patientId;

  const PatientManagementHub({super.key, required this.patientId});

  @override
  Widget build(BuildContext context) {
    final patientProvider = Provider.of<PatientProvider>(context);
    final Patient? patient = patientProvider.getById(patientId);

    if (patient == null) {
      return const Scaffold(
        body: Center(
          child: Text(
            "Patient not found",
            style: TextStyle(color: Colors.white),
          ),
        ),
      );
    }

    // final lastVital = patient.vitals.isNotEmpty ? patient.vitals.last : null;
    final lastLab = patient.labs.isNotEmpty ? patient.labs.last : null;
    final lastPharm = patient.pharmacy.isNotEmpty ? patient.pharmacy.last : null;

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text("${patient.firstName} ${patient.lastName}"),
        backgroundColor: Colors.black,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            _header("Patient Summary"),
            _infoCard([
              "ART Number: ${patient.artNumber}",
              "Status: ${patient.artStatus}",
              "Regimen: ${patient.arvRegimen ?? 'Not set'}",
              "Next Appointment: ${patient.nextAppointment ?? 'Not set'}",
            ]),

            const SizedBox(height: 20),

            _header("Auto-Generated Next Appointments"),
            _infoCard([
              "Next Pharmacy Pickup: ${_dateOrNA(lastPharm?.nextPickupDate)}",
              "Next Viral Load (6 months): ${_sixMonthsFrom(lastLab?.date)}",
              "Next CD4 (6 months): ${_sixMonthsFrom(lastLab?.date)}",
            ]),

            const SizedBox(height: 20),

            _header("Update Patient Information"),

            _actionButton(
              context,
              icon: Icons.monitor_heart,
              label: "Update Vitals",
              screen: UpdateVitalsScreen(patientId: patientId),
            ),

            _actionButton(
              context,
              icon: Icons.bloodtype,
              label: "Update Labs (CD4 / VL)",
              screen: UpdateLabsScreen(patientId: patientId),
            ),

            _actionButton(
              context,
              icon: Icons.local_pharmacy,
              label: "Update Pharmacy",
              screen: UpdatePharmacyScreen(patientId: patientId),
            ),

            const SizedBox(height: 25),

            _header("Messages"),
            Container(
              height: 450,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ClinicianMessagesTab(patient: patient),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _header(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.tealAccent,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _infoCard(List<String> lines) {
    return Card(
      color: const Color(0xFF1E1E1E),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: lines
              .map((e) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Text(e, style: const TextStyle(color: Colors.white)),
                  ))
              .toList(),
        ),
      ),
    );
  }

  Widget _actionButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Widget screen,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: ElevatedButton.icon(
        icon: Icon(icon),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.tealAccent,
          foregroundColor: Colors.black,
          minimumSize: const Size(double.infinity, 48),
        ),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
        },
      ),
    );
  }

  String _dateOrNA(DateTime? date) {
    if (date == null) return "N/A";
    return "${date.year}-${date.month}-${date.day}";
  }

  String _sixMonthsFrom(DateTime? date) {
    if (date == null) return "N/A";
    final d = DateTime(date.year, date.month + 6, date.day);
    return "${d.year}-${d.month}-${d.day}";
  }
}
