// lib/models/app_user.dart

enum UserRole {
  admin,
  clinician,
  patient,
}

class AppUser {
  final String id;          // also used as Patient.id for patients
  final String name;
  final String username;
  final String password;
  final UserRole role;

  // Location (mainly for clinician & patient)
  final String? province;
  final String? district;
  final String? facility;

  // For patients only (quick link to their ART profile)
  final String? artNumber;

  const AppUser({
    required this.id,
    required this.name,
    required this.username,
    required this.password,
    required this.role,
    this.province,
    this.district,
    this.facility,
    this.artNumber,
  });

  AppUser copyWith({
    String? name,
    String? username,
    String? password,
    UserRole? role,
    String? province,
    String? district,
    String? facility,
    String? artNumber,
  }) {
    return AppUser(
      id: id,
      name: name ?? this.name,
      username: username ?? this.username,
      password: password ?? this.password,
      role: role ?? this.role,
      province: province ?? this.province,
      district: district ?? this.district,
      facility: facility ?? this.facility,
      artNumber: artNumber ?? this.artNumber,
    );
  }
}
