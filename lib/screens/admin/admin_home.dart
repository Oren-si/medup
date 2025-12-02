import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';// ✅ NEW TAB IMPORT

// ADMIN TABS
import 'dashboard_tab.dart';
import 'clinicians_tab.dart';
import 'reports_tab.dart';
import 'clinician_list_tab.dart'; // ✅ NEW TAB IMPORT

class AdminHome extends StatefulWidget {
  static const routeName = '/admin-home';

  const AdminHome({super.key});

  @override
  State<AdminHome> createState() => _AdminHomeState();
}

class _AdminHomeState extends State<AdminHome> {
  int _index = 0;

  // -------------------------------------------
  // SCREENS (4 TABS NOW)
  // -------------------------------------------
  final screens = const [
    DashboardTab(),
    CliniciansTab(),
    ClinicianListTab(),   // ✅ NEW TAB
    ReportsTab(),
  ];

  final titles = const [
    "National Overview",
    "Create Clinician",
    "Clinician List",     // ✅ NEW TITLE
    "Reports",
  ];

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    final user = auth.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFF121212),

      appBar: AppBar(
        title: Text(
          titles[_index],
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        backgroundColor: const Color(0xFF141414),

        // USER NAME + LOGOUT BUTTON
        actions: [
          if (user != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Center(
                child: Text(
                  user.name,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.white70,
                  ),
                ),
              ),
            ),

          IconButton(
            icon: const Icon(Icons.logout, color: Colors.redAccent),
            onPressed: () {
              auth.logout();
              Navigator.of(context).pushNamedAndRemoveUntil(
                '/login',
                (route) => false,
              );
            },
          ),
        ],
      ),

      body: SafeArea(
        child: screens[_index],
      ),

      // -------------------------------------------
      // NEW BOTTOM NAV BAR (4 TABS)
      // -------------------------------------------
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        selectedItemColor: Colors.tealAccent,
        unselectedItemColor: Colors.white60,
        backgroundColor: const Color(0xFF1E1E1E),
        onTap: (i) {
          setState(() => _index = i);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: "Dashboard",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_add),
            label: "Create",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.group),
            label: "List",            // ✔ CLINICIAN LIST TAB
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.analytics),
            label: "Reports",
          ),
        ],
      ),
    );
  }
}
