import 'package:flutter/foundation.dart';
import 'package:padhai/repositories/study_repository.dart';
import 'package:padhai/services/groq_service.dart';

/// ViewModel for the AI Mock Paper Generator screen.
class MockTestViewModel extends ChangeNotifier {
  final GroqService _groqService;
  final StudyRepository _repository;

  MockTestViewModel({GroqService? groqService, StudyRepository? repository})
    : _groqService = groqService ?? GroqService(),
      _repository = repository ?? StudyRepository();

  String? _selectedSubject;
  List<String> _selectedModules = [];
  String _duration = '3 Hours';
  bool _isGenerating = false;
  String? _generatedPaper;

  String? get selectedSubject => _selectedSubject;
  List<String> get selectedModules => List.unmodifiable(_selectedModules);
  String get duration => _duration;
  bool get isGenerating => _isGenerating;
  String? get generatedPaper => _generatedPaper;

  List<String> get availableSubjects =>
      _repository.getSubjects().map((s) => s.title).toList();

  List<String> get availableModules {
    if (_selectedSubject == null) return [];
    final subject = _repository.findSubjectByTitle(_selectedSubject!);
    return subject?.modules.map((m) => m.title).toList() ?? [];
  }

  void selectSubject(String? subject) {
    _selectedSubject = subject;
    _selectedModules = [];
    notifyListeners();
  }

  void toggleModule(String module, bool selected) {
    if (selected) {
      _selectedModules.add(module);
    } else {
      _selectedModules.remove(module);
    }
    notifyListeners();
  }

  void setDuration(String? duration) {
    _duration = duration ?? '3 Hours';
    notifyListeners();
  }

  void clearPaper() {
    _generatedPaper = null;
    notifyListeners();
  }

  /// Generates a mock paper; returns an error message on validation/API failure, or `null` on success.
  Future<String?> generatePaper({
    required String title,
    required String marks,
  }) async {
    if (_selectedSubject == null || _selectedModules.isEmpty) {
      return 'Please select subject and at least one module';
    }

    _isGenerating = true;
    notifyListeners();

    try {
      final resolvedTitle = title.trim().isNotEmpty
          ? title.trim()
          : 'Mock Examination';
      final resolvedMarks = marks.trim().isNotEmpty ? marks.trim() : '100';

      final prompt =
          '''
You are an expert Indian Law examination paper setter. Create a complete mock examination paper with the following details:

**University Examination**
**Subject:** $_selectedSubject
**Paper Title:** $resolvedTitle
**Total Marks:** $resolvedMarks
**Duration:** $_duration
**Modules Covered:** ${_selectedModules.join(", ")}

Please generate a professional examination paper that includes:

1. **Header** with university name placeholder, subject, date, marks, and instructions

2. **Instructions** section (attempt rules, question distribution)

3. **Questions** divided into sections:
   - Section A: Short answer questions (2-3 marks each)
   - Section B: Medium answer questions (5-10 marks each)  
   - Section C: Long answer/Essay questions (15-20 marks each)

4. Include relevant:
   - Case law references where applicable
   - Statutory provisions
   - Practical problems/hypotheticals
   - "Or" choices for some questions

Format the paper professionally using markdown. Make questions challenging but fair for semester examination level.
''';

      _generatedPaper = await _groqService.generateText(prompt);
      return null;
    } catch (e) {
      return 'Error: $e';
    } finally {
      _isGenerating = false;
      notifyListeners();
    }
  }
}
