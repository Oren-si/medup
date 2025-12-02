import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/chat_provider.dart';
import '../../providers/auth_provider.dart';
import '../../models/patient.dart';

class ClinicianChatScreen extends StatefulWidget {
  final Patient patient;

  const ClinicianChatScreen({super.key, required this.patient});

  @override
  State<ClinicianChatScreen> createState() => _ClinicianChatScreenState();
}

class _ClinicianChatScreenState extends State<ClinicianChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scroll = ScrollController();

  @override
  Widget build(BuildContext context) {
    final chat = Provider.of<ChatProvider>(context);
    final auth = Provider.of<AuthProvider>(context);

    final clinician = auth.currentUser!;
    final messages = chat.getMessagesForPatient(widget.patient.id);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("${widget.patient.firstName} ${widget.patient.lastName}"),
        backgroundColor: Colors.black,
      ),

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scroll,
              padding: const EdgeInsets.all(16),
              itemCount: messages.length,
              itemBuilder: (_, i) {
                final m = messages[i];
                final isMe = m.fromClinician;

                return Align(
                  alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: isMe ? Colors.tealAccent : Colors.grey.shade800,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      m.text,
                      style: TextStyle(
                        color: isMe ? Colors.black : Colors.white,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Input bar
          Container(
            color: const Color(0xFF1E1E1E),
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      hintText: "Type message...",
                      hintStyle: TextStyle(color: Colors.white54),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.tealAccent),
                  onPressed: () {
                    final text = _controller.text.trim();
                    if (text.isEmpty) return;

                    chat.sendMessage(
                      patientId: widget.patient.id,
                      senderId: clinician.id,
                      senderName: clinician.name,
                      fromClinician: true,
                      text: text,
                    );

                    _controller.clear();

                    Future.delayed(const Duration(milliseconds: 100), () {
                      _scroll.jumpTo(_scroll.position.maxScrollExtent);
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
