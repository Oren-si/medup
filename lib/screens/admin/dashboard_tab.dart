import 'package:flutter/material.dart';

class DashboardTab extends StatelessWidget {
  const DashboardTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "National Overview",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),

          // KPI CARDS ROW
          Row(
            children: const [
              Expanded(child: _KpiCard(title: "Total Patients", value: "1280")),
              SizedBox(width: 8),
              Expanded(child: _KpiCard(title: "High VL", value: "92")),
              SizedBox(width: 8),
              Expanded(child: _KpiCard(title: "Low CD4", value: "134")),
            ],
          ),

          const SizedBox(height: 20),

          // LINE GRAPH PLACEHOLDER
          _ChartSection(
            title: "Viral Load Trend",
            height: 230,
          ),

          const SizedBox(height: 20),

          _ChartSection(
            title: "CD4 Progression",
            height: 230,
          ),

          const SizedBox(height: 20),

          _ChartSection(
            title: "Patients Distribution (Heatmap / Pivot)",
            height: 260,
          ),
        ],
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String title;
  final String value;

  const _KpiCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(value,
                style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.tealAccent)),
            const SizedBox(height: 6),
            Text(title, style: const TextStyle(color: Colors.white70)),
          ],
        ),
      ),
    );
  }
}

class _ChartSection extends StatelessWidget {
  final String title;
  final double height;

  const _ChartSection({required this.title, required this.height});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: SizedBox(
        height: height,
        child: Center(
          child: Text(
            "$title (Chart Here)",
            style: const TextStyle(color: Colors.white54),
          ),
        ),
      ),
    );
  }
}
