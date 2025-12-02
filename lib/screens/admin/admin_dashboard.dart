import 'package:flutter/material.dart';
import 'dashboard_tab.dart';
import 'clinicians_tab.dart';
import 'reports_tab.dart';

class AdminDashboard extends StatefulWidget {
  static const routeName = '/admin';

  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Tab> _tabs = const [
    Tab(icon: Icon(Icons.dashboard), text: "Dashboard"),
    Tab(icon: Icon(Icons.medical_services), text: "Clinicians"),
    Tab(icon: Icon(Icons.bar_chart), text: "Reports"),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Panel"),
        bottom: TabBar(
          controller: _tabController,
          tabs: _tabs,
          indicatorColor: Colors.tealAccent,
          labelColor: Colors.tealAccent,
          unselectedLabelColor: Colors.white70,
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          DashboardTab(),
          CliniciansTab(),
          ReportsTab(),
        ],
      ),
    );
  }
}
