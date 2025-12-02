import 'package:flutter/foundation.dart';
import '../models/chat_message.dart';

class ChatProvider with ChangeNotifier {
  final List<ChatMessage> _messages = [];

  List<ChatMessage> getMessagesForPatient(String patientId) {
    return _messages.where((m) => m.patientId == patientId).toList();
  }

  void sendMessage({
    required String patientId,
    required String senderId,
    required String senderName,
    required bool fromClinician,
    required String text,
  }) {
    _messages.add(
      ChatMessage(
        patientId: patientId,
        senderId: senderId,
        senderName: senderName,
        fromClinician: fromClinician,
        text: text,
        timestamp: DateTime.now(),
      ),
    );

    notifyListeners();
  }

  // 🔵 FIX #1 — return all patient IDs with messages
  List<String> getAllPatientsWithMessages() {
    return _messages
        .map((m) => m.patientId)
        .toSet()
        .toList();
  }

  // 🔵 FIX #2 — return latest message for listing in inbox
  ChatMessage? getLastMessageForPatient(String patientId) {
    final msgs = _messages.where((m) => m.patientId == patientId).toList();
    if (msgs.isEmpty) return null;

    msgs.sort((a, b) => a.timestamp.compareTo(b.timestamp));
    return msgs.last;
  }
}
