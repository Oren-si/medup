import 'package:flutter/material.dart';
import 'patient_management/patient_management_hub.dart';

class ManagePatientHome extends StatelessWidget {
  final String patientId;

  const ManagePatientHome({super.key, required this.patientId});

  @override
  Widget build(BuildContext context) {
    return PatientManagementHub(patientId: patientId);
  }
}
