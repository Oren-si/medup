import 'package:flutter/foundation.dart';
import '../models/patient.dart';
import '../models/patient_labs.dart';
import '../models/patient_pharmacy.dart';

class ReportProvider with ChangeNotifier {
  // ---------------------------------------------
  // TOTAL REGISTERED PATIENTS
  // ---------------------------------------------
  int totalPatients(List<Patient> patients) => patients.length;


  // ---------------------------------------------
  // PATIENTS WITH RECENT VIRAL LOAD (last 12 months)
  // ---------------------------------------------
  int patientsWithRecentViralLoad(List<Patient> patients) {
    int count = 0;

    for (final p in patients) {
      if (p.labs.isEmpty) continue;

      final latest = p.labs.reduce(
        (a, b) => a.date.isAfter(b.date) ? a : b,
      );

      if (DateTime.now().difference(latest.date).inDays <= 365) {
        count++;
      }
    }
    return count;
  }


  // ---------------------------------------------
  // HIGH VIRAL LOAD (VL >= 1000)
  // ---------------------------------------------
  int highViralLoad(List<Patient> patients) {
    int count = 0;

    for (final p in patients) {
      if (p.labs.isEmpty) continue;

      final latest = _latestLab(p.labs);
      if (latest.viralLoad != null && latest.viralLoad! >= 1000) {
        count++;
      }
    }

    return count;
  }


  // ---------------------------------------------
  // LOW VIRAL LOAD (VL < 1000)
  // ---------------------------------------------
  int lowViralLoad(List<Patient> patients) {
    int count = 0;

    for (final p in patients) {
      if (p.labs.isEmpty) continue;

      final latest = _latestLab(p.labs);
      if (latest.viralLoad != null && latest.viralLoad! < 1000) {
        count++;
      }
    }

    return count;
  }


  // ---------------------------------------------
  // AVERAGE CD4 COUNT
  // ---------------------------------------------
  double averageCd4(List<Patient> patients) {
    int total = 0;
    int count = 0;

    for (final p in patients) {
      for (final lab in p.labs) {
        if (lab.cd4Count != null) {
          total += lab.cd4Count!;
          count++;
        }
      }
    }

    if (count == 0) return 0;
    return total / count;
  }


  // ---------------------------------------------
  // PATIENTS WITH PHARMACY PICK-UP THIS MONTH
  // ---------------------------------------------
  int pharmacyThisMonth(List<Patient> patients) {
    int count = 0;

    final now = DateTime.now();

    for (final p in patients) {
      if (p.pharmacy.isEmpty) continue;

      final latest = _latestPharmacy(p.pharmacy);
      if (latest.pickupDate.year == now.year &&
          latest.pickupDate.month == now.month) {
        count++;
      }
    }

    return count;
  }


  // ---------------------------------------------
  // INTERNAL HELPERS
  // ---------------------------------------------
  PatientLabs _latestLab(List<PatientLabs> labs) {
    return labs.reduce((a, b) => a.date.isAfter(b.date) ? a : b);
  }

  PatientPharmacy _latestPharmacy(List<PatientPharmacy> records) {
    return records.reduce((a, b) => a.pickupDate.isAfter(b.pickupDate) ? a : b);
  }
}
