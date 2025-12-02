import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/reminder_provider.dart';
import '../../../models/patient.dart';

class PatientReminderTab extends StatelessWidget {
  final Patient patient;

  const PatientReminderTab({super.key, required this.patient});

  @override
  Widget build(BuildContext context) {
    final reminderProvider = Provider.of<ReminderProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.tealAccent,
        child: const Icon(Icons.add, color: Colors.black),
        onPressed: () async {
          final time = await showTimePicker(
            context: context,
            initialTime: const TimeOfDay(hour: 20, minute: 0),
          );

          if (time != null) {
            final now = DateTime.now();
            final reminderTime = DateTime(
              now.year,
              now.month,
              now.day,
              time.hour,
              time.minute,
            );

            reminderProvider.addReminder(reminderTime);
          }
        },
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Daily Drug Reminders",
              style: TextStyle(
                color: Colors.tealAccent,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: reminderProvider.reminders.length,
                itemBuilder: (context, i) {
                  final r = reminderProvider.reminders[i];

                  return Card(
                    color: const Color(0xFF1E1E1E),
                    child: ListTile(
                      title: Text(
                        "Reminder: ${r.time.hour.toString().padLeft(2, '0')}:${r.time.minute.toString().padLeft(2, '0')}",
                        style: const TextStyle(color: Colors.white),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.redAccent),
                        onPressed: () {
                          reminderProvider.removeReminder(r.id);
                        },
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // Running Low Warning
            if (reminderProvider.isRunningLow)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.redAccent.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  "⚠ You are running low on pills.\nOnly ${reminderProvider.daysLeft} days left.",
                  style: const TextStyle(color: Colors.redAccent),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
