import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../../providers/patient_provider.dart';
import '../../models/patient.dart';

// Patient Tabs
import 'tabs/patient_tab_dashboard.dart';
import 'tabs/patient_tab_vitals.dart';
import 'tabs/patient_tab_labs.dart';
import 'tabs/patient_tab_pharmacy.dart';
import 'tabs/patient_tab_messages.dart';
import 'tabs/patient_tab_reminders.dart';   // ✅ NEW REMINDERS TAB

import '../auth/login_screen.dart';

class PatientHome extends StatefulWidget {
  static const routeName = '/patient-home';

  const PatientHome({super.key});

  @override
  State<PatientHome> createState() => _PatientHomeState();
}

class _PatientHomeState extends State<PatientHome> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    final patientProvider = Provider.of<PatientProvider>(context);

    Patient? currentPatient;

    // Try to match logged-in user to patient using ART Number
    final user = auth.currentUser;
    if (user != null && user.artNumber != null) {
      try {
        currentPatient = patientProvider.patients.firstWhere(
              (p) => p.artNumber == user.artNumber,
        );
      } catch (_) {
        currentPatient = null;
      }
    }

    // Fallback for testing (if no match)
    if (currentPatient == null && patientProvider.patients.isNotEmpty) {
      currentPatient = patientProvider.patients.first;
    }

    if (currentPatient == null) {
      return Scaffold(
        backgroundColor: const Color(0xFF121212),
        body: const Center(
          child: Text(
            "No patient profile found.\nAsk your clinician to register you.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
        ),
      );
    }

    // -----------------------------------------
    // PATIENT SCREENS (NOW INCLUDES REMINDERS)
    // -----------------------------------------
    final screens = [
      PatientDashboardTab(patient: currentPatient),
      PatientVitalsTab(patient: currentPatient),
      PatientLabsTab(patient: currentPatient),
      PatientPharmacyTab(patient: currentPatient),
      PatientReminderTab(patient: currentPatient),     // ✅ NEW
      PatientMessagesTab(patient: currentPatient),
    ];

    // AppBar Titles
    final titles = [
      "My ART Dashboard",
      "My Vitals",
      "My Lab Results",
      "My Pharmacy",
      "Drug Reminders",     // ✅ NEW
      "Messages",
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF121212),

      appBar: AppBar(
        backgroundColor: const Color(0xFF121212),
        centerTitle: true,
        title: Text(
          titles[_index],
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        // -----------------------------------------
        // LOGOUT BUTTON
        // -----------------------------------------
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.redAccent),
            tooltip: "Logout",
            onPressed: () {
              auth.logout();
              Navigator.pushReplacementNamed(context, LoginScreen.routeName);
            },
          ),
        ],
      ),

      body: screens[_index],

      // -----------------------------------------
      // BOTTOM NAVIGATION UPDATED WITH REMINDERS
      // -----------------------------------------
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        selectedItemColor: Colors.tealAccent,
        unselectedItemColor: Colors.white60,
        backgroundColor: const Color(0xFF1E1E1E),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Vitals",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bloodtype),
            label: "Labs",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_pharmacy),
            label: "Pharmacy",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.alarm),
            label: "Reminders",    // ✅ NEW TAB
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: "Messages",
          ),
        ],
      ),
    );
  }
}
