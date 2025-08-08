import 'package:chat_app/auth/auth_service.dart';
import 'package:chat_app/chat/chat_service.dart';
import 'package:chat_app/components/textfield.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ChatPage extends StatelessWidget {
  final String recieverEmail;
  final String recieverID;

  ChatPage({
    super.key,
    required this.recieverEmail,
    required this.recieverID,
  });



  final TextEditingController _messageController = TextEditingController();
  final ChatService _chat = ChatService();
  final AuthService _auth = AuthService();

  void sendMessage() async {
    if (_messageController.text.isNotEmpty) {
      await _chat.sendMessage(recieverID, _messageController.text);
      _messageController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(recieverEmail),
      ),
      body: Column(
        children: [
          Expanded(
            child: _buildMessageList(),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            child: _buildUserInput(),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageList() {
    final String senderID = _auth.getCurrentUser()!.uid;
    return StreamBuilder(
      stream: _chat.getMessages(senderID, recieverID),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Text("Error loading messages.");
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Text("Loading messages...");
        }

        final docs = snapshot.data!.docs;

        return ListView(
          padding: const EdgeInsets.all(8),
          children: docs.map((doc) => _buildMessageItem(doc)).toList(),
        );
      },
    );
  }

  Widget _buildMessageItem(QueryDocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    bool isMe = data['senderID'] == _auth.getCurrentUser()!.uid;

    return Container(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isMe ? Colors.blue[100] : Colors.grey[300],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(data['message']),
      ),
    );
  }

  Widget _buildUserInput() {
    return Row(
      children: [
        Expanded(
          child: MyTextField(
            place_holder: "Message",
            obsure_text: false,
            controller: _messageController,
          ),
        ),
        IconButton(
          onPressed: sendMessage,
          icon: Icon(Icons.send),
        ),
      ],
    );
  }
}
