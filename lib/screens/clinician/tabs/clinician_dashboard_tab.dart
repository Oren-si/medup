import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class ClinicianDashboardTab extends StatelessWidget {
  const ClinicianDashboardTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitle("Facility Overview"),
            const SizedBox(height: 10),
            _buildTopStats(),
            const SizedBox(height: 25),

            _buildTitle("Viral Load Distribution"),
            const SizedBox(height: 10),
            _buildViralLoadPieChart(),
            const SizedBox(height: 25),

            _buildTitle("CD4 Levels Summary"),
            const SizedBox(height: 10),
            _buildCD4BarChart(),
            const SizedBox(height: 25),

            _buildTitle("Pharmacy Pickup Trend (Last 6 Months)"),
            const SizedBox(height: 10),
            _buildPharmacyLineChart(),
          ],
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // Title widget
  // ----------------------------------------------------------
  Widget _buildTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  // ----------------------------------------------------------
  // Top summary: Total Patients, High VL, Low VL, Pharmacy
  // ----------------------------------------------------------
  Widget _buildTopStats() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildStatBox("Total Patients", "482"),
        _buildStatBox("High VL", "42"),
        _buildStatBox("Low VL", "290"),
        _buildStatBox("Pharmacy", "364"),
      ],
    );
  }

  Widget _buildStatBox(String title, String value) {
    return Container(
      width: 90,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1F1F1F),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Colors.tealAccent,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white60,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  // ----------------------------------------------------------
  // Viral Load Pie Chart
  // ----------------------------------------------------------
  Widget _buildViralLoadPieChart() {
    return Container(
      height: 220,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1F1F1F),
        borderRadius: BorderRadius.circular(12),
      ),
      child: PieChart(
        PieChartData(
          borderData: FlBorderData(show: false),
          sections: [
            PieChartSectionData(
              color: Colors.redAccent,
              value: 42,
              title: "High VL",
              radius: 70,
              titleStyle: const TextStyle(color: Colors.white),
            ),
            PieChartSectionData(
              color: Colors.greenAccent,
              value: 290,
              title: "Low VL",
              radius: 70,
              titleStyle: const TextStyle(color: Colors.black),
            ),
            PieChartSectionData(
              color: Colors.orangeAccent,
              value: 150,
              title: "Unknown",
              radius: 70,
              titleStyle: const TextStyle(color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // CD4 Summary Bar Chart
  // ----------------------------------------------------------
  Widget _buildCD4BarChart() {
    return Container(
      height: 240,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1F1F1F),
        borderRadius: BorderRadius.circular(12),
      ),
      child: BarChart(
        BarChartData(
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  switch (value.toInt()) {
                    case 0:
                      return const Text("Normal", style: TextStyle(color: Colors.white));
                    case 1:
                      return const Text("Abnormal", style: TextStyle(color: Colors.white));
                    default:
                      return const Text("");
                  }
                },
              ),
            ),
            leftTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
          ),
          barGroups: [
            BarChartGroupData(
              x: 0,
              barRods: [BarChartRodData(toY: 320, color: Colors.greenAccent)],
            ),
            BarChartGroupData(
              x: 1,
              barRods: [BarChartRodData(toY: 90, color: Colors.redAccent)],
            ),
          ],
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // Pharmacy Line Chart (6 months trend)
  // ----------------------------------------------------------
  Widget _buildPharmacyLineChart() {
    return Container(
      height: 250,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1F1F1F),
        borderRadius: BorderRadius.circular(12),
      ),
      child: LineChart(
        LineChartData(
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  const months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun"];
                  if (value.toInt() < months.length) {
                    return Text(months[value.toInt()],
                        style: const TextStyle(color: Colors.white, fontSize: 10));
                  }
                  return const Text("");
                },
              ),
            ),
            leftTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
          ),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              isCurved: true,
              color: Colors.tealAccent,
              barWidth: 3,
              spots: const [
                FlSpot(0, 120),
                FlSpot(1, 130),
                FlSpot(2, 150),
                FlSpot(3, 180),
                FlSpot(4, 160),
                FlSpot(5, 200),
              ],
            )
          ],
        ),
      ),
    );
  }
}
