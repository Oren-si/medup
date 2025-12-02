import 'package:flutter/material.dart';

class ReportsTab extends StatelessWidget {
  const ReportsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: const [
          _ReportCard(title: "Patients by Province"),
          SizedBox(height: 12),
          _ReportCard(title: "Patients by District"),
          SizedBox(height: 12),
          _ReportCard(title: "Patients by Facility"),
          SizedBox(height: 12),
          _ReportCard(title: "High Viral Load (>1000)"),
          SizedBox(height: 12),
          _ReportCard(title: "Low CD4 (<200)"),
        ],
      ),
    );
  }
}

class _ReportCard extends StatelessWidget {
  final String title;

  const _ReportCard({required this.title});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: SizedBox(
        height: 180,
        child: Center(
          child: Text(
            "$title (Table/Chart)",
            style: const TextStyle(color: Colors.white70),
          ),
        ),
      ),
    );
  }
}
