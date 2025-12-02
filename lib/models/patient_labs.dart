class PatientLabs {
  final DateTime date;
  final int? viralLoad; // copies/mL
  final int? cd4Count;  // cells/mm3

  PatientLabs({
    required this.date,
    this.viralLoad,
    this.cd4Count,
  });

  bool get isHighVL => viralLoad != null && viralLoad! >= 1000;
  bool get isLowVL  => viralLoad != null && viralLoad! < 1000;
}
