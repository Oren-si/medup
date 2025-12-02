import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';

class ClinicianListTab extends StatelessWidget {
  const ClinicianListTab({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    final clinicians = auth.clinicians;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Registered Clinicians"),
      ),
      body: clinicians.isEmpty
          ? const Center(
              child: Text(
                "No clinicians registered yet.",
                style: TextStyle(fontSize: 16, color: Colors.white70),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: clinicians.length,
              itemBuilder: (ctx, i) {
                final c = clinicians[i];
                return Card(
                  color: const Color(0xFF222222),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    title: Text(c.name,
                        style: const TextStyle(
                            color: Colors.white, fontSize: 17)),
                    subtitle: Text(
                      "${c.province} → ${c.district} → ${c.facility}",
                      style:
                          const TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                    trailing: Text(
                      c.username,
                      style: const TextStyle(color: Colors.tealAccent),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
