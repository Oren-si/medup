// lib/screens/clinician/tabs/clinician_patient_list_tab.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/patient_provider.dart';
import '../../../providers/auth_provider.dart';
import '../../../models/patient.dart';

// Correct import based on your folder structure
import '../patient_management/patient_management_hub.dart';

class ClinicianPatientListTab extends StatefulWidget {
  const ClinicianPatientListTab({super.key});

  @override
  State<ClinicianPatientListTab> createState() =>
      _ClinicianPatientListTabState();
}

class _ClinicianPatientListTabState extends State<ClinicianPatientListTab> {
  String _search = "";

  @override
  Widget build(BuildContext context) {
    final patientProvider = Provider.of<PatientProvider>(context);
    final auth = Provider.of<AuthProvider>(context);

    final clinician = auth.currentUser!;

    // ------------------------------------------------------
    // Filter: Only patients assigned to THIS clinician's facility
    // ------------------------------------------------------
    List<Patient> myPatients = patientProvider.patients.where((p) {
      return p.province == clinician.province &&
          p.district == clinician.district &&
          p.facility == clinician.facility;
    }).toList();

    // ------------------------------------------------------
    // Search filtering
    // ------------------------------------------------------
    if (_search.isNotEmpty) {
      myPatients = myPatients.where((p) {
        final searchText = _search.toLowerCase();
        return p.name.toLowerCase().contains(searchText) ||
            p.artNumber.toLowerCase().contains(searchText);
      }).toList();
    }

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: Column(
        children: [
          // ------------------------------------------------------
          // Search Bar
          // ------------------------------------------------------
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (value) => setState(() => _search = value),
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search, color: Colors.white70),
                hintText: "Search patient by name or ART number...",
                hintStyle: const TextStyle(color: Colors.white54),
                filled: true,
                fillColor: const Color(0xFF1E1E1E),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          // ------------------------------------------------------
          // PATIENT LIST
          // ------------------------------------------------------
          Expanded(
            child: myPatients.isEmpty
                ? const Center(
                    child: Text(
                      "No patients found",
                      style: TextStyle(color: Colors.white54),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: myPatients.length,
                    itemBuilder: (context, index) {
                      final p = myPatients[index];

                      return Card(
                        color: const Color(0xFF1E1E1E),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          title: Text(
                            p.name,   // <-- This is valid, your Patient model defines "name"
                            style: const TextStyle(
                              color: Colors.tealAccent,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            "ART#: ${p.artNumber}",
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                          trailing: const Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.white54,
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    PatientManagementHub(patientId: p.id),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
