class PatientVitals {
  final DateTime date;
  final double? weightKg;
  final double? heightCm;
  final String? bloodPressure; // "120/80"
  final int? pulse; // bpm
  final double? temperature; // °C

  PatientVitals({
    required this.date,
    this.weightKg,
    this.heightCm,
    this.bloodPressure,
    this.pulse,
    this.temperature,
  });
}
