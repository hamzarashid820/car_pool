import 'package:flutter/material.dart';
import '../models/message_model.dart';

class ChatProvider extends ChangeNotifier {
  List<MessageModel> _messages = [];

  List<MessageModel> get messages => _messages;

  ChatProvider() {
    // Add some initial messages for demo
    _messages = [
      MessageModel(
        id: '1',
        senderId: ChatSenderId.driver,
        message: 'Hello! I\'m on my way to pick you up.',
        timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
      ),
      MessageModel(
        id: '2',
        senderId: ChatSenderId.rider,
        message: 'Great! I\'ll be waiting at the pickup point.',
        timestamp: DateTime.now().subtract(const Duration(minutes: 8)),
      ),
      MessageModel(
        id: '3',
        senderId: ChatSenderId.driver,
        message: 'I\'m 5 minutes away.',
        timestamp: DateTime.now().subtract(const Duration(minutes: 3)),
      ),
    ];
  }

  void sendMessage(String text) {
    final message = MessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      senderId: ChatSenderId.rider,
      message: text,
      timestamp: DateTime.now(),
    );
    _messages = [..._messages, message];
    notifyListeners();
  }
}
