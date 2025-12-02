import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import 'package:medup_art_app/models/patient.dart';

class AdminLineChart extends StatelessWidget {
  final List<Patient> profiles;

  const AdminLineChart({super.key, required this.profiles});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    // Map: monthIndex (0 = 5 months ago .. 5 = current) → list of VLs
    final List<List<double>> vlBuckets = List.generate(6, (_) => []);

    for (final p in profiles) {
      for (final l in p.labs) {
        if (l.viralLoad == null) continue;
        final diffMonths =
            (now.year - l.date.year) * 12 + (now.month - l.date.month);
        if (diffMonths < 0 || diffMonths > 5) continue;
        final bucketIndex = 5 - diffMonths; // older → left, recent → right
        vlBuckets[bucketIndex].add(l.viralLoad!.toDouble());
      }
    }

    final spots = <FlSpot>[];
    for (int i = 0; i < 6; i++) {
      if (vlBuckets[i].isEmpty) {
        spots.add(FlSpot(i.toDouble(), 0));
      } else {
        final sum = vlBuckets[i].reduce((a, b) => a + b);
        final avg = sum / vlBuckets[i].length;
        spots.add(FlSpot(i.toDouble(), avg));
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
            "Average Viral Load (Last 6 Months)",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 240,
            child: LineChart(
              LineChartData(
                minY: 0,
                borderData: FlBorderData(show: false),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (_) => const FlLine(
                    color: Colors.white12,
                    strokeWidth: 1,
                  ),
                ),
                titlesData: FlTitlesData(
                  topTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false)),
                  rightTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false)),
                  leftTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, _) {
                        final index = value.toInt();
                        if (index < 0 || index > 5) return const SizedBox();
                        final monthDate =
                            DateTime(now.year, now.month - (5 - index));
                        return Text(
                          "${monthDate.month}/${monthDate.year % 100}",
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 10),
                        );
                      },
                    ),
                  ),
                ),
                lineBarsData: [
                  LineChartBarData(
                    isCurved: true,
                    color: Colors.tealAccent,
                    barWidth: 3,
                    dotData: FlDotData(show: true),
                    belowBarData: BarAreaData(
                      show: true,
                      color: Colors.tealAccent.withOpacity(0.15),
                    ),
                    spots: spots,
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
