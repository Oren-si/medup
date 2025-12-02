// lib/providers/auth_provider.dart
import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../models/app_user.dart';

class AuthProvider with ChangeNotifier {
  final List<AppUser> _users = [];
  AppUser? _currentUser;

  AppUser? get currentUser => _currentUser;

  // READ-ONLY LISTS
  List<AppUser> get clinicians =>
      _users.where((u) => u.role == UserRole.clinician).toList();

  List<AppUser> get patients =>
      _users.where((u) => u.role == UserRole.patient).toList();

  // ───────────────────────────────────────────
  // SEED DEFAULT ADMIN
  // ───────────────────────────────────────────
  void seedDefaultAdmin() {
    if (_users.any((u) => u.role == UserRole.admin)) return;

    _users.add(
      AppUser(
        id: const Uuid().v4(),
        name: "National Admin",
        username: "admin",
        password: "admin123",
        role: UserRole.admin,
        province: "National",
        district: "HQ",
        facility: "Central Office",
      ),
    );
  }

  // ───────────────────────────────────────────
  // LOGIN / LOGOUT
  // ───────────────────────────────────────────
  bool login(String username, String password) {
    final normalized = username.trim().toLowerCase();

    try {
      final user = _users.firstWhere(
        (u) =>
            u.username.toLowerCase() == normalized && u.password == password,
      );
      _currentUser = user;
      notifyListeners();
      return true;
    } catch (_) {
      return false;
    }
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }

  // ───────────────────────────────────────────
  // CREATE CLINICIAN
  // ───────────────────────────────────────────
  AppUser createClinician({
    required String name,
    required String username,
    required String password,
    required String province,
    required String district,
    required String facility,
  }) {
    final normalized = username.trim().toLowerCase();

    if (_users.any((u) => u.username.toLowerCase() == normalized)) {
      throw Exception("Username already exists");
    }

    final clinician = AppUser(
      id: const Uuid().v4(),
      name: name,
      username: normalized,
      password: password,
      role: UserRole.clinician,
      province: province,
      district: district,
      facility: facility,
    );

    _users.add(clinician);
    notifyListeners();
    return clinician;
  }

  void updateClinician({
    required String id,
    String? name,
    String? username,
    String? password,
    String? province,
    String? district,
    String? facility,
  }) {
    final index =
        _users.indexWhere((u) => u.id == id && u.role == UserRole.clinician);
    if (index == -1) return;

    final existing = _users[index];
    final normalized = username?.trim().toLowerCase();

    if (normalized != null &&
        normalized != existing.username &&
        _users.any((u) => u.username.toLowerCase() == normalized)) {
      throw Exception("Username already taken");
    }

    _users[index] = existing.copyWith(
      name: name,
      username: normalized,
      password: password,
      province: province,
      district: district,
      facility: facility,
    );

    notifyListeners();
  }

  void deleteClinician(String id) {
    _users.removeWhere(
      (u) => u.id == id && u.role == UserRole.clinician,
    );
    notifyListeners();
  }

  // ───────────────────────────────────────────
  // CREATE PATIENT LOGIN (ONLY LOGIN ACCOUNT)
  // id from here will be reused in PatientProvider
  // ───────────────────────────────────────────
  AppUser createPatient({
    required String name,
    required String username,
    required String password,
    required String artNumber,
    required String province,
    required String district,
    required String facility,
  }) {
    final normalized = username.trim().toLowerCase();

    if (_users.any((u) => u.username.toLowerCase() == normalized)) {
      throw Exception("Username already exists");
    }

    final patientUser = AppUser(
      id: const Uuid().v4(),
      name: name,
      username: normalized,
      password: password,
      role: UserRole.patient,
      artNumber: artNumber,
      province: province,
      district: district,
      facility: facility,
    );

    _users.add(patientUser);
    notifyListeners();
    return patientUser;
  }

  void updatePatient({
    required String id,
    String? name,
    String? username,
    String? password,
    String? artNumber,
    String? province,
    String? district,
    String? facility,
  }) {
    final index =
        _users.indexWhere((u) => u.id == id && u.role == UserRole.patient);
    if (index == -1) return;

    final existing = _users[index];
    final normalized = username?.trim().toLowerCase();

    if (normalized != null &&
        normalized != existing.username &&
        _users.any((u) => u.username.toLowerCase() == normalized)) {
      throw Exception("Username already exists");
    }

    _users[index] = existing.copyWith(
      name: name,
      username: normalized,
      password: password,
      artNumber: artNumber,
      province: province,
      district: district,
      facility: facility,
    );

    notifyListeners();
  }

  void deletePatient(String id) {
    _users.removeWhere(
      (u) => u.id == id && u.role == UserRole.patient,
    );
    notifyListeners();
  }
}
