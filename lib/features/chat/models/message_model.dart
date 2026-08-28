class MessageModel {
  MessageModel({
    required this.id,
    required this.senderId,
    required this.message,
    required this.timestamp,
  });

  final String id;
  final String senderId;
  final String message;
  final DateTime timestamp;
}

class ChatSenderId {
  static const String driver = 'driver';
  static const String rider = 'rider';
}
