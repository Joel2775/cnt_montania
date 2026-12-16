class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.sender,
    required this.text,
    required this.isSystem,
    required this.createdAt,
  });

  final int id;
  final String sender;
  final String text;
  final bool isSystem;
  final DateTime createdAt;

  factory ChatMessage.fromMap(Map<String, dynamic> map) {
    return ChatMessage(
      id: map['id'] as int,
      sender: map['sender'] as String,
      text: map['text'] as String,
      isSystem: map['is_system'] as bool? ?? false,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }
}
