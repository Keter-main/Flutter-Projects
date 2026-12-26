/// Represents a single message in the AI tutor chat.
class ChatMessage {
  final String role;
  final String text;

  const ChatMessage({required this.role, required this.text});

  bool get isUser => role == 'user';
}
