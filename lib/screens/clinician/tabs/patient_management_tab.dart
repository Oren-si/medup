import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/patient_provider.dart';
import '../../../providers/auth_provider.dart';
import '../../../models/patient.dart';

class PatientManagementTab extends StatefulWidget {
  const PatientManagementTab({super.key});

  @override
  State<PatientManagementTab> createState() => _PatientManagementTabState();
}

class _PatientManagementTabState extends State<PatientManagementTab> {
  final _formKey = GlobalKey<FormState>();

  // FORM FIELDS
  String? artStatus;
  String? treatmentLine;
  String? regimen;

  double? cd4;
  double? viralLoad;

  int? daysOfDrugs;
  DateTime? nextPickupDate;

  @override
  Widget build(BuildContext context) {
    final patientProvider = Provider.of<PatientProvider>(context);
    final auth = Provider.of<AuthProvider>(context);

    // Logged-in clinician
    final clinician = auth.currentUser!;

    // --- FILTER PATIENTS FOR THIS CLINICIAN ---
    final List<Patient> patients = patientProvider.patients.where((p) =>
        p.province == clinician.province &&
        p.district == clinician.district &&
        p.facility == clinician.facility).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // ===========================
                //       HEADER
                // ===========================
                const Text(
                  "Manage Patient ART Information",
                  style: TextStyle(
                    color: Colors.tealAccent,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                // ===========================
                //   SEARCH PATIENT FIELD
                // ===========================
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: "Search by ART Number",
                  ),
                  style: const TextStyle(color: Colors.white),
                ),

                const SizedBox(height: 30),

                // =====================================
                //          ART STATUS
                // =====================================
                _label("ART Status"),
                DropdownButtonFormField<String>(
                  dropdownColor: Colors.black,
                  value: artStatus,
                  items: ["Active", "Inactive", "Lost", "Transferred"]
                      .map((e) => DropdownMenuItem(
                            value: e,
                            child: Text(e, style: const TextStyle(color: Colors.white)),
                          ))
                      .toList(),
                  onChanged: (v) => setState(() => artStatus = v),
                ),

                const SizedBox(height: 20),

                // =====================================
                //       Treatment Line
                // =====================================
                _label("Treatment Line"),
                DropdownButtonFormField<String>(
                  dropdownColor: Colors.black,
                  value: treatmentLine,
                  items: ["First Line", "Second Line", "Third Line"]
                      .map((e) => DropdownMenuItem(
                            value: e,
                            child: Text(e, style: const TextStyle(color: Colors.white)),
                          ))
                      .toList(),
                  onChanged: (v) => setState(() => treatmentLine = v),
                ),

                const SizedBox(height: 20),

                // =====================================
                //          LAB RESULTS
                // =====================================
                const Text(
                  "Lab & CD4 Results",
                  style: TextStyle(
                    color: Colors.tealAccent,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),

                _label("CD4 Count"),
                TextFormField(
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "CD4"),
                  style: const TextStyle(color: Colors.white),
                  onSaved: (v) => cd4 = double.tryParse(v ?? "0"),
                ),

                const SizedBox(height: 10),

                _label("Viral Load"),
                TextFormField(
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "VL"),
                  style: const TextStyle(color: Colors.white),
                  onSaved: (v) => viralLoad = double.tryParse(v ?? "0"),
                ),

                const SizedBox(height: 30),

                // =====================================
                //           PHARMACY
                // =====================================
                const Text(
                  "Pharmacy Information",
                  style: TextStyle(
                    color: Colors.tealAccent,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),

                _label("Regimen"),
                DropdownButtonFormField<String>(
                  dropdownColor: Colors.black,
                  value: regimen,
                  items: ["TDF/3TC/DTG", "ABC/3TC/LPV/r", "AZT/3TC/NVP"]
                      .map((e) => DropdownMenuItem(
                            value: e,
                            child: Text(e, style: const TextStyle(color: Colors.white)),
                          ))
                      .toList(),
                  onChanged: (v) => setState(() => regimen = v),
                ),

                const SizedBox(height: 10),

                _label("Days of Drugs"),
                TextFormField(
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "Days"),
                  style: const TextStyle(color: Colors.white),
                  onSaved: (v) => daysOfDrugs = int.tryParse(v ?? "0"),
                ),

                const SizedBox(height: 10),

                _label("Next Pickup Date"),
                TextFormField(
                  readOnly: true,
                  controller: TextEditingController(
                    text: nextPickupDate == null
                        ? ""
                        : nextPickupDate!.toIso8601String().split("T")[0],
                  ),
                  decoration: const InputDecoration(
                    suffixIcon: Icon(Icons.date_range),
                  ),
                  onTap: () async {
                    DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2035),
                    );
                    if (picked != null) {
                      setState(() => nextPickupDate = picked);
                    }
                  },
                ),

                const SizedBox(height: 40),

                // =====================================
                //             SAVE BUTTON
                // =====================================
                Center(
                  child: ElevatedButton(
                    onPressed: () {
                      if (!_formKey.currentState!.validate()) return;
                      _formKey.currentState!.save();

                      // TODO: Save to PatientProvider
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Patient updated successfully!"),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.tealAccent,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      "SAVE UPDATES",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.white70,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
