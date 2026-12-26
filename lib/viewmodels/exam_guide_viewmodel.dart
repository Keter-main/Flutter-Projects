import 'package:flutter/foundation.dart';
import 'package:padhai/repositories/study_repository.dart';
import 'package:padhai/services/groq_service.dart';

/// ViewModel for the Exam Guide AI Study Planner screen.
class ExamGuideViewModel extends ChangeNotifier {
  final GroqService _groqService;
  final StudyRepository _repository;

  ExamGuideViewModel({GroqService? groqService, StudyRepository? repository})
    : _groqService = groqService ?? GroqService(),
      _repository = repository ?? StudyRepository();

  String? _selectedSubject;
  String? _selectedModule;
  DateTime? _deadline;
  bool _entireSubject = true;
  bool _isGenerating = false;
  String? _generatedPlan;

  String? get selectedSubject => _selectedSubject;
  String? get selectedModule => _selectedModule;
  DateTime? get deadline => _deadline;
  bool get entireSubject => _entireSubject;
  bool get isGenerating => _isGenerating;
  String? get generatedPlan => _generatedPlan;

  List<String> get availableSubjects =>
      _repository.getSubjects().map((s) => s.title).toList();

  List<String> get availableModules {
    if (_selectedSubject == null) return [];
    final subject = _repository.findSubjectByTitle(_selectedSubject!);
    return subject?.modules.map((m) => m.title).toList() ?? [];
  }

  void selectSubject(String? subject) {
    _selectedSubject = subject;
    _selectedModule = null;
    notifyListeners();
  }

  void selectModule(String? module) {
    _selectedModule = module;
    notifyListeners();
  }

  void setEntireSubject(bool value) {
    _entireSubject = value;
    notifyListeners();
  }

  void setDeadline(DateTime? date) {
    _deadline = date;
    notifyListeners();
  }

  void clearPlan() {
    _generatedPlan = null;
    notifyListeners();
  }

  /// Generates a study plan; returns an error message on validation/API failure, or `null` on success.
  Future<String?> generatePlan() async {
    if (_selectedSubject == null || _deadline == null) {
      return 'Please select subject and deadline';
    }

    _isGenerating = true;
    notifyListeners();

    try {
      final daysLeft = _deadline!.difference(DateTime.now()).inDays;
      final scope = _entireSubject
          ? 'entire subject'
          : 'module: $_selectedModule';

      final prompt =
          '''
You are an expert Indian Law exam preparation coach. Create a detailed, day-by-day study plan for:

Subject: $_selectedSubject
Scope: $scope
Days until exam: $daysLeft days
Target: Indian Law student preparing for university semester exams

Please provide:
1. A structured daily schedule
2. Key topics to cover each day
3. Time allocation suggestions
4. Revision strategy for the last few days
5. Important case laws to focus on (if applicable)
6. Memory tips specific to this legal subject

Format it clearly with headings and bullet points.
''';

      _generatedPlan = await _groqService.generateText(prompt);
      return null;
    } catch (e) {
      return 'Error: $e';
    } finally {
      _isGenerating = false;
      notifyListeners();
    }
  }
}
