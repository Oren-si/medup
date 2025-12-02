import 'package:flutter/material.dart';
import '../models/reminder.dart';
import '../services/notification_service.dart';
import '../models/patient_pharmacy.dart';

class ReminderProvider extends ChangeNotifier {
  final List<Reminder> _reminders = [];

  int remainingPills = 0;
  DateTime? nextPickupDate;

  List<Reminder> get reminders => _reminders;

  // Add reminder
  void addReminder(DateTime time) {
    // Generate a 32-bit ID for notifications
    final int notificationId = DateTime.now().millisecondsSinceEpoch.remainder(100000);
    
    final reminder = Reminder(
      id: notificationId.toString(),
      time: time,
    );

    _reminders.add(reminder);
    NotificationService.scheduleDailyReminder(
      notificationId,
      time,
      "It’s time to take your ART medication.",
    );

    notifyListeners();
  }

  void removeReminder(String id) {
    _reminders.removeWhere((r) => r.id == id);
    // Note: Ideally we should also cancel the notification here using the ID
    notifyListeners();
  }

  // Sync pharmacy records to calculate pill count
  void updatePharmacyInfo(PatientPharmacy record) {
    remainingPills = record.daysDispensed;
    nextPickupDate = record.nextPickupDate;
    notifyListeners();
  }

  // Daily decrement when a reminder fires
  void pillTaken() {
    if (remainingPills > 0) {
      remainingPills -= 1;
      notifyListeners();
    }
  }

  bool get isRunningLow => remainingPills <= 3;

  int get daysLeft => remainingPills;
}
