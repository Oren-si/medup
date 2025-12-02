import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import 'package:medup_art_app/models/patient.dart';

class AdminPieChart extends StatelessWidget {
  final List<Patient> profiles;

  const AdminPieChart({super.key, required this.profiles});

  @override
  Widget build(BuildContext context) {
    final Map<String, int> counts = {
      "Active": 0,
      "Lost to Follow Up": 0,
      "Transferred Out": 0,
      "Dead": 0,
    };

    for (final p in profiles) {
      final status = p.artStatus ?? "Active";
      if (counts.containsKey(status)) {
        counts[status] = counts[status]! + 1;
      } else {
        counts[status] = 1;
      }
    }

    final total = counts.values.fold<int>(0, (a, b) => a + b);
    if (total == 0) {
      return _emptyState();
    }

    final sections = <PieChartSectionData>[];
    final colors = [
      Colors.tealAccent,
      Colors.orangeAccent,
      Colors.blueAccent,
      Colors.redAccent,
    ];

    int i = 0;
    counts.forEach((status, value) {
      if (value == 0) return;
      final percent = (value / total) * 100;
      sections.add(
        PieChartSectionData(
          color: colors[i % colors.length],
          value: value.toDouble(),
          title: "${percent.toStringAsFixed(0)}%",
          radius: 55,
          titleStyle: const TextStyle(
            color: Colors.black,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
      i++;
    });

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "ART Status Breakdown",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 220,
            child: PieChart(
              PieChartData(
                sectionsSpace: 2,
                centerSpaceRadius: 40,
                sections: sections,
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Legend
          Wrap(
            spacing: 12,
            runSpacing: 6,
            children: counts.entries.map((e) {
              final color = colors[counts.keys.toList().indexOf(e.key) %
                  colors.length];
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    "${e.key} (${e.value})",
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 11,
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _emptyState() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Text(
          "No ART status data available",
          style: TextStyle(color: Colors.white54),
        ),
      ),
    );
  }
}
