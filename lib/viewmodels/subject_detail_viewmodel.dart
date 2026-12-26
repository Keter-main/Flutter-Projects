import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:padhai/models/study_event.dart';
import 'package:padhai/models/study_file.dart';
import 'package:padhai/models/subject.dart';
import 'package:padhai/repositories/study_repository.dart';
import 'package:padhai/services/groq_service.dart';
import 'package:padhai/services/ocr_service.dart';

/// ViewModel for the Subject Detail screen (Syllabus, Library, and AI Summary).
class SubjectDetailViewModel extends ChangeNotifier {
  final Subject subject;
  final StudyRepository _repository;
  final GroqService _groqService;
  final OcrService _ocrService;

  SubjectDetailViewModel({
    required this.subject,
    StudyRepository? repository,
    GroqService? groqService,
    OcrService? ocrService,
  }) : _repository = repository ?? StudyRepository(),
       _groqService = groqService ?? GroqService(),
       _ocrService = ocrService ?? OcrService();

  List<StudyFile> _uploadedFiles = [];
  bool _isSearching = false;
  String _fileSearchQuery = '';

  List<StudyFile> get uploadedFiles => List.unmodifiable(_uploadedFiles);
  bool get isSearching => _isSearching;
  String get fileSearchQuery => _fileSearchQuery;

  List<StudyFile> get filteredFiles {
    if (_fileSearchQuery.isEmpty) return uploadedFiles;
    final query = _fileSearchQuery.toLowerCase();
    return _uploadedFiles
        .where((f) => f.filePath.toLowerCase().contains(query))
        .toList();
  }

  Future<void> init() async {
    await _repository.setLastStudied(subject.code);
    await loadFiles();
  }

  Future<void> loadFiles() async {
    _uploadedFiles = await _repository.getFilesBySubject(subject.code);
    notifyListeners();
  }

  void toggleSearch() {
    _isSearching = !_isSearching;
    if (!_isSearching) {
      _fileSearchQuery = '';
    }
    notifyListeners();
  }

  void updateFileSearchQuery(String query) {
    _fileSearchQuery = query;
    notifyListeners();
  }

  /// Picks a PDF file under 5MB and persists it to the local database.
  /// Returns `null` if the user cancelled the picker.
  Future<({bool success, String message})?> uploadPdf() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );

      if (result == null) return null;

      final pickedFile = result.files.single;
      if (pickedFile.size > 5 * 1024 * 1024) {
        return (
          success: false,
          message: 'PDF too big! Please upload files under 5MB.',
        );
      }

      final path = pickedFile.path;
      if (path == null) {
        return (success: false, message: 'Could not read file path.');
      }

      await _repository.addFile(
        StudyFile(
          subjectCode: subject.code,
          filePath: path,
          summary: '',
          uploadedAt: DateTime.now(),
        ),
      );

      await loadFiles();
      return (success: true, message: 'File uploaded successfully!');
    } catch (e) {
      return (success: false, message: 'Error uploading file: $e');
    }
  }

  Future<String> summarizeFile(StudyFile file) async {
    var text = await _ocrService.extractTextFromPdf(file.filePath);
    if (text.length > 50000) {
      text = '${text.substring(0, 50000)}... [Truncated]';
    }
    return _groqService.summarizeText(text);
  }

  Future<void> deleteFile(int id) async {
    await _repository.deleteFile(id);
    await loadFiles();
  }

  Future<void> addCalendarEvent({
    required String title,
    required DateTime date,
  }) async {
    await _repository.addEvent(
      StudyEvent(
        title: title,
        description: 'Study session for ${subject.title}',
        eventDate: date,
      ),
    );
  }
}
