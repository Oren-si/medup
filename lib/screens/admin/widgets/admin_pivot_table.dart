import 'package:flutter/material.dart';

import 'package:medup_art_app/models/patient.dart';

class AdminPivotTable extends StatelessWidget {
  final List<Patient> profiles;

  const AdminPivotTable({super.key, required this.profiles});

  @override
  Widget build(BuildContext context) {
    final Map<String, _FacilityStat> stats = {};

    for (final p in profiles) {
      final key = "${p.province} | ${p.district} | ${p.facility}";
      stats.putIfAbsent(key, () => _FacilityStat());
      final s = stats[key]!;

      s.total++;

      final status = p.artStatus ?? "Active";
      switch (status) {
        case "Active":
          s.active++;
          break;
        case "Lost to Follow Up":
          s.ltfu++;
          break;
        case "Transferred Out":
          s.transferred++;
          break;
        case "Dead":
          s.dead++;
          break;
        default:
          s.other++;
      }
    }

    final rows = stats.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));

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
            "Facility ART Summary",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingTextStyle: const TextStyle(
                color: Colors.tealAccent,
                fontWeight: FontWeight.bold,
              ),
              dataTextStyle: const TextStyle(color: Colors.white70),
              columns: const [
                DataColumn(label: Text("Province | District | Facility")),
                DataColumn(label: Text("Total")),
                DataColumn(label: Text("Active")),
                DataColumn(label: Text("LTFU")),
                DataColumn(label: Text("Transferred")),
                DataColumn(label: Text("Dead")),
              ],
              rows: rows
                  .map(
                    (e) => DataRow(
                      cells: [
                        DataCell(Text(e.key)),
                        DataCell(Text(e.value.total.toString())),
                        DataCell(Text(e.value.active.toString())),
                        DataCell(Text(e.value.ltfu.toString())),
                        DataCell(Text(e.value.transferred.toString())),
                        DataCell(Text(e.value.dead.toString())),
                      ],
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _FacilityStat {
  int total = 0;
  int active = 0;
  int ltfu = 0;
  int transferred = 0;
  int dead = 0;
  int other = 0;
}
