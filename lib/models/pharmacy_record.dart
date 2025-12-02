class PharmacyRecord {
  final String regimen;
  final int daysOfDrugs;
  final DateTime nextPickupDate;
  final DateTime dateGiven;

  PharmacyRecord({
    required this.regimen,
    required this.daysOfDrugs,
    required this.nextPickupDate,
    required this.dateGiven,
  });
}
