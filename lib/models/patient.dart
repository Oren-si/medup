import 'patient_vitals.dart';
import 'patient_labs.dart';
import 'patient_pharmacy.dart';

class Patient {
  final String id;
  final String firstName;
  final String lastName;

  // ✨ NEW GETTERS
  String get name => "$firstName $lastName";
  String get fullName => "$firstName $lastName";
  String get shortName => "$firstName ${lastName.isNotEmpty ? lastName[0] : ''}.";
  
  int get age {
    try {
      final birth = DateTime.parse(dob);
      final today = DateTime.now();
      int age = today.year - birth.year;
      if (today.month < birth.month ||
          (today.month == birth.month && today.day < birth.day)) {
        age--;
      }
      return age;
    } catch (_) {
      return 0;
    }
  }

  String get searchable =>
      "$firstName $lastName $artNumber".toLowerCase();

  // Demographics
  final String gender;
  final String dob; 
  String phone;
  final String nrc;
  String address;
  String nextOfKin;

  // ART Info
  String artNumber;
  String artStatus;
  String treatmentLine;
  String? arvRegimen;
  String artStartDate;
  String? nextAppointment;
  String? notes;

  // Facility info
  final String province;
  final String district;
  final String facility;

  // Clinical records
  final List<PatientVitals> vitals;
  final List<PatientLabs> labs;
  final List<PatientPharmacy> pharmacy;

  Patient({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.dob,
    required this.phone,
    required this.nrc,
    required this.address,
    required this.nextOfKin,
    required this.artNumber,
    required this.artStatus,
    required this.treatmentLine,
    this.arvRegimen,
    required this.artStartDate,
    this.nextAppointment,
    this.notes,
    required this.province,
    required this.district,
    required this.facility,
    List<PatientVitals>? vitals,
    List<PatientLabs>? labs,
    List<PatientPharmacy>? pharmacy,
  })  : vitals = vitals ?? [],
        labs = labs ?? [],
        pharmacy = pharmacy ?? [];
}
