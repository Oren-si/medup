// lib/screens/patient/tabs/patient_messages_tab.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../models/patient.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/chat_provider.dart';

class PatientMessagesTab extends StatefulWidget {
  final Patient patient;

  const PatientMessagesTab({super.key, required this.patient});

  @override
  State<PatientMessagesTab> createState() => _PatientMessagesTabState();
}

class _PatientMessagesTabState extends State<PatientMessagesTab> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chat = Provider.of<ChatProvider>(context);
    final auth = Provider.of<AuthProvider>(context);

    final patientId = widget.patient.id;
    final currentUser = auth.currentUser;
    final messages = chat.getMessagesForPatient(patientId);

    return Column(
      children: [
        // ---------------- MESSAGES LIST ----------------
        Expanded(
          child: Container(
            color: const Color(0xFF121212),
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final m = messages[index];

                // On the patient app: "me" = NOT fromClinician
                final isMe = !m.fromClinician;

                return Align(
                  alignment:
                      isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.all(10),
                    constraints: const BoxConstraints(maxWidth: 280),
                    decoration: BoxDecoration(
                      color: isMe
                          ? Colors.tealAccent
                          : const Color(0xFF1E1E1E),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!isMe)
                          Text(
                            m.senderName,
                            style: TextStyle(
                              color:
                                  isMe ? Colors.black87 : Colors.tealAccent,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        if (!isMe) const SizedBox(height: 2),
                        Text(
                          m.text,
                          style: TextStyle(
                            color: isMe ? Colors.black87 : Colors.white,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Align(
                          alignment: Alignment.bottomRight,
                          child: Text(
                            _formatTime(m.timestamp),
                            style: TextStyle(
                              color: isMe ? Colors.black54 : Colors.white60,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),

        // ---------------- INPUT BAR ----------------
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          color: const Color(0xFF1E1E1E),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _messageController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    hintText: "Type a message to your clinician...",
                    hintStyle: TextStyle(color: Colors.white54),
                    border: InputBorder.none,
                  ),
                  minLines: 1,
                  maxLines: 4,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.send, color: Colors.tealAccent),
                onPressed: () => _sendMessage(chat, auth),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _sendMessage(ChatProvider chat, AuthProvider auth) {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    final currentUser = auth.currentUser;
    if (currentUser == null) return;

    final patientId = widget.patient.id;

    chat.sendMessage(
      patientId: patientId,
      senderId: currentUser.id,
      senderName: currentUser.name,
      fromClinician: false, // this is the PATIENT side
      text: text,
    );

    _messageController.clear();

    // Auto-scroll to bottom
    Future.delayed(const Duration(milliseconds: 100), () {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    });
  }

  String _formatTime(DateTime time) {
    final h = time.hour.toString().padLeft(2, '0');
    final m = time.minute.toString().padLeft(2, '0');
    return "$h:$m";
  }
}
