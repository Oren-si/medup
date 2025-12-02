class PatientPharmacy {
  final DateTime pickupDate;
  final String regimen;         // ARV regimen
  final int daysDispensed;      // 30, 60, 90
  final DateTime? nextPickupDate;
  final String? adherenceNote;  // optional comment

  PatientPharmacy({
    required this.pickupDate,
    required this.regimen,
    required this.daysDispensed,
    this.nextPickupDate,
    this.adherenceNote,
  });
}
