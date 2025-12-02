// lib/providers/patient_provider.dart

import 'package:flutter/material.dart';

import '../models/patient.dart';
import '../models/patient_vitals.dart';
import '../models/patient_labs.dart';
import '../models/patient_pharmacy.dart';

class PatientProvider extends ChangeNotifier {
  final List<Patient> _patients = [];

  List<Patient> get patients => _patients;

  // -----------------------------------------------------------
  // ADD A NEW PATIENT
  // -----------------------------------------------------------
  void addPatient(Patient p) {
    _patients.add(p);
    notifyListeners();
  }

  // -----------------------------------------------------------
  // CREATE PATIENT FROM FORM (matches UI call)
  // -----------------------------------------------------------
  void createPatientFromForm({
    required String id,
    required String firstName,
    required String lastName,
    required String gender,
    required String dob,
    required String phone,
    required String nrc,
    required String address,
    required String nextOfKin,
    required String artNumber,
    required String artStatus,
    required String treatmentLine,
    required String artStartDate,
    String? nextAppointment,
    String? notes,
    required String province,
    required String district,
    required String facility,
  }) {
    final newPatient = Patient(
      id: id,
      firstName: firstName,
      lastName: lastName,
      gender: gender,
      dob: dob,
      phone: phone,
      nrc: nrc,
      address: address,
      nextOfKin: nextOfKin,
      artNumber: artNumber,
      artStatus: artStatus,
      treatmentLine: treatmentLine,
      artStartDate: artStartDate,
      nextAppointment: nextAppointment,
      notes: notes,
      province: province,
      district: district,
      facility: facility,
    );

    addPatient(newPatient);
  }

  // -----------------------------------------------------------
  // FIND PATIENT BY ID
  // -----------------------------------------------------------
  Patient? getById(String id) {
    try {
      return _patients.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }

  // -----------------------------------------------------------
  // ADD VITALS RECORD
  // -----------------------------------------------------------
  void addVitals(String patientId, PatientVitals record) {
    final patient = getById(patientId);
    if (patient == null) return;

    patient.vitals.add(record);

    // Auto-generate next appointment (3 months)
    final nextVisit = DateTime.now().add(const Duration(days: 90));
    patient.nextAppointment = _formatDate(nextVisit);

    notifyListeners();
  }

  // -----------------------------------------------------------
  // ADD LAB RESULTS (CD4 + VIRAL LOAD)
  // -----------------------------------------------------------
  void addLabResults(String patientId, PatientLabs lab) {
    final patient = getById(patientId);
    if (patient == null) return;

    patient.labs.add(lab);

    // Next VL/CD4 monitoring is 6 months ahead
    final next6Months = DateTime.now().add(const Duration(days: 180));
    patient.nextAppointment = _formatDate(next6Months);

    notifyListeners();
  }

  // -----------------------------------------------------------
  // ADD PHARMACY RECORD
  // -----------------------------------------------------------
  void addPharmacyRecord(String patientId, PatientPharmacy pharm) {
    final patient = getById(patientId);
    if (patient == null) return;

    patient.pharmacy.add(pharm);

    // Next appointment is automatically the next pickup date
    if (pharm.nextPickupDate != null) {
      patient.nextAppointment = _formatDate(pharm.nextPickupDate!);
    }

    notifyListeners();
  }

  // -----------------------------------------------------------
  // UPDATE PATIENT DEMOGRAPHICS
  // -----------------------------------------------------------
  void updatePatientInfo(
    String id, {
    String? address,
    String? phone,
    String? nextOfKin,
  }) {
    final patient = getById(id);
    if (patient == null) return;

    if (address != null) patient.address = address;
    if (phone != null) patient.phone = phone;
    if (nextOfKin != null) patient.nextOfKin = nextOfKin;

    notifyListeners();
  }

  // -----------------------------------------------------------
  // DATE FORMATTER (YYYY-MM-DD)
  // -----------------------------------------------------------
  String _formatDate(DateTime d) {
    return "${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}";
  }
}
