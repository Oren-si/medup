class ChatMessage {
  final String patientId;
  final String senderId;
  final String senderName;
  final bool fromClinician;
  final String text;
  final DateTime timestamp;

  ChatMessage({
    required this.patientId,
    required this.senderId,
    required this.senderName,
    required this.fromClinician,
    required this.text,
    required this.timestamp,
  });
}
