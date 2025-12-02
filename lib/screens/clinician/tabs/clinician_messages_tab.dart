import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../models/patient.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/chat_provider.dart';

class ClinicianMessagesTab extends StatefulWidget {
  final Patient patient;

  const ClinicianMessagesTab({super.key, required this.patient});

  @override
  State<ClinicianMessagesTab> createState() => _ClinicianMessagesTabState();
}

class _ClinicianMessagesTabState extends State<ClinicianMessagesTab> {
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

    final patient = widget.patient;
    final messages = chat.getMessagesForPatient(patient.id);

    return Column(
      children: [
        // MESSAGES LIST
        Expanded(
          child: Container(
            color: const Color(0xFF121212),
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final m = messages[index];
                final isMe = m.fromClinician;

                return Align(
                  alignment: isMe
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.all(10),
                    constraints: const BoxConstraints(maxWidth: 300),
                    decoration: BoxDecoration(
                      color: isMe
                          ? Colors.tealAccent
                          : Colors.blueGrey.shade900,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!isMe)
                          Text(
                            m.senderName,
                            style: const TextStyle(
                              color: Colors.tealAccent,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        Text(
                          m.text,
                          style: TextStyle(
                            color: isMe ? Colors.black : Colors.white,
                            fontSize: 14,
                          ),
                        ),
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

        // INPUT BAR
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
                    hintText: "Message patient...",
                    hintStyle: TextStyle(color: Colors.white54),
                    border: InputBorder.none,
                  ),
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
    final clinician = auth.currentUser!;
    final patient = widget.patient;

    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    chat.sendMessage(
      patientId: patient.id,
      senderId: clinician.id,
      senderName: clinician.name,
      fromClinician: true,
      text: text,
    );

    _messageController.clear();

    Future.delayed(const Duration(milliseconds: 100), () {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    });
  }

  String _formatTime(DateTime t) {
    final h = t.hour.toString().padLeft(2, "0");
    final m = t.minute.toString().padLeft(2, "0");
    return "$h:$m";
  }
}
