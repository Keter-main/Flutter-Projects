import 'package:flutter/foundation.dart';
import 'package:padhai/models/chat_message.dart';
import 'package:padhai/models/subject.dart';
import 'package:padhai/repositories/study_repository.dart';
import 'package:padhai/services/groq_service.dart';

/// ViewModel for the AI Study Assistant chat screen.
class ChatViewModel extends ChangeNotifier {
  final GroqService _groqService;
  final StudyRepository _repository;

  ChatViewModel({GroqService? groqService, StudyRepository? repository})
    : _groqService = groqService ?? GroqService(),
      _repository = repository ?? StudyRepository();

  String? _selectedSubject;
  String _topic = '';
  bool _isChatStarted = false;
  final List<ChatMessage> _messages = [];
  bool _isLoading = false;

  String? get selectedSubject => _selectedSubject;
  String get topic => _topic;
  bool get isChatStarted => _isChatStarted;
  List<ChatMessage> get messages => List.unmodifiable(_messages);
  bool get isLoading => _isLoading;

  List<String> get availableSubjects {
    final subjects = _repository.getSubjects().map((s) => s.title).toList();
    subjects.insert(0, 'General Queries');
    return subjects;
  }

  void initialize({Subject? initialSubject, String? initialPrompt}) {
    if (initialSubject != null) {
      _selectedSubject = initialSubject.title;
    }

    if (initialPrompt != null && initialPrompt.isNotEmpty) {
      _selectedSubject = 'General Queries';
      _topic = 'Quick Question';
      _isChatStarted = true;
      _messages.add(
        const ChatMessage(
          role: 'model',
          text: "Hello! I'm your AI study assistant. How can I help you today?",
        ),
      );
      notifyListeners();
      sendMessage(initialPrompt);
    }
  }

  void selectSubject(String? subject) {
    _selectedSubject = subject;
    notifyListeners();
  }

  void updateTopic(String topic) {
    _topic = topic;
  }

  bool startChat() {
    if (_selectedSubject == null || _topic.trim().isEmpty) {
      return false;
    }

    _isChatStarted = true;
    _messages.add(
      ChatMessage(
        role: 'model',
        text:
            'Hello! I am ready to help you with **$_selectedSubject** specifically regarding *$_topic*. Ask me anything!',
      ),
    );
    notifyListeners();
    return true;
  }

  void exitChat() {
    _isChatStarted = false;
    notifyListeners();
  }

  Future<void> sendMessage(String rawText) async {
    final text = rawText.trim();
    if (text.isEmpty) return;

    _messages.add(ChatMessage(role: 'user', text: text));
    _isLoading = true;
    notifyListeners();

    try {
      final contextPrompt =
          '''You are an expert Indian Law tutor. 
Subject: $_selectedSubject
Topic: $_topic

Format your response using markdown:
- Use **bold** for key terms
- Use bullet points for lists
- Use numbered lists for steps
- Use > for important quotes or provisions
- Use ### for section headings

Question: $text''';

      final response = await _groqService.generateText(contextPrompt);
      _messages.add(ChatMessage(role: 'model', text: response));
    } catch (e) {
      _messages.add(ChatMessage(role: 'model', text: 'Error: $e'));
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
