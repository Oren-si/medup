import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import 'package:medup_art_app/models/patient.dart';

class AdminBarChart extends StatelessWidget {
  final List<Patient> profiles;

  const AdminBarChart({super.key, required this.profiles});

  @override
  Widget build(BuildContext context) {
    int normal = 0; // CD4 ≥ 200
    int low = 0;    // CD4 < 200

    for (final P in profiles) {
      for (final l in P.labs) {
        if (l.cd4Count == null) continue;
        if (l.cd4Count! >= 200) {
          normal++;
        } else {
          low++;
        }
      }
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "CD4 Count Distribution",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 240,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceEvenly,
                borderData: FlBorderData(show: false),
                gridData: FlGridData(show: false),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, _) {
                        switch (value.toInt()) {
                          case 0:
                            return const Text(
                              "Normal\n(≥200)",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: Colors.white70, fontSize: 11),
                            );
                          case 1:
                            return const Text(
                              "Low\n(<200)",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: Colors.white70, fontSize: 11),
                            );
                          default:
                            return const SizedBox();
                        }
                      },
                    ),
                  ),
                ),
                barGroups: [
                  BarChartGroupData(
                    x: 0,
                    barRods: [
                      BarChartRodData(
                        toY: normal.toDouble(),
                        width: 28,
                        color: Colors.tealAccent,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ],
                  ),
                  BarChartGroupData(
                    x: 1,
                    barRods: [
                      BarChartRodData(
                        toY: low.toDouble(),
                        width: 28,
                        color: Colors.redAccent,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
