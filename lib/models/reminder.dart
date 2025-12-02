class Reminder {
  final String id;
  DateTime time;        // Time to take medication
  bool enabled;

  Reminder({
    required this.id,
    required this.time,
    this.enabled = true,
  });
}
