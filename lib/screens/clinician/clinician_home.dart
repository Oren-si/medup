import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';

// Tabs
import 'tabs/clinician_dashboard_tab.dart';
import 'tabs/clinician_patient_list_tab.dart';
import 'tabs/clinician_create_patient_tab.dart';
import 'tabs/clinician_profile_tab.dart';
import 'tabs/patient_management_tab.dart';


class ClinicianHome extends StatefulWidget {
  static const routeName = '/clinician-home';

  const ClinicianHome({super.key});

  @override
  State<ClinicianHome> createState() => _ClinicianHomeState();
}

class _ClinicianHomeState extends State<ClinicianHome> {
  int _index = 0;

  final screens = const [
    ClinicianDashboardTab(),
    ClinicianPatientListTab(),
    ClinicianCreatePatientTab(),
    ClinicianProfileTab(),
    PatientManagementTab(),
  
  ];

  final titles = const [
    "Dashboard",
    "My Patients",
    "Register Patient",
    "My Profile",
    "Manage Patients",
  ];

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    final user = auth.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFF121212),

      appBar: AppBar(
        backgroundColor: const Color(0xFF121212),
        title: Text(
          titles[_index],
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        actions: [
          if (user != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Center(
                child: Text(
                  user.name,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ),
            ),
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.redAccent),
            onPressed: () {
              auth.logout();
              Navigator.pushNamedAndRemoveUntil(
                  context, '/login', (route) => false);
            },
          ),
        ],
      ),

      body: screens[_index],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        selectedItemColor: Colors.tealAccent,
        unselectedItemColor: Colors.white54,
        backgroundColor: const Color(0xFF1E1E1E),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: "Dashboard"),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: "Patients"),
          BottomNavigationBarItem(icon: Icon(Icons.person_add), label: "Register"),
          BottomNavigationBarItem(icon: Icon(Icons.account_circle), label: "Profile"),
          BottomNavigationBarItem(icon: Icon(Icons.manage_accounts), label: "Manage"),
          BottomNavigationBarItem(icon: Icon(Icons.chat),label: "Messages",),

        ],
      ),
    );
  }
}
