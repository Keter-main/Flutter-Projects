import 'package:padhai/data/database_helper.dart';
import 'package:padhai/data/semester8_subjects.dart';
import 'package:padhai/models/study_event.dart';
import 'package:padhai/models/study_file.dart';
import 'package:padhai/models/subject.dart';

/// Repository abstracting subject catalog and local SQLite persistence.
class StudyRepository {
  final DatabaseHelper _dbHelper;

  StudyRepository({DatabaseHelper? dbHelper})
    : _dbHelper = dbHelper ?? DatabaseHelper.instance;

  List<Subject> getSubjects() => semester8Subjects;

  Subject? findSubjectByCode(String code) {
    return semester8Subjects.where((s) => s.code == code).firstOrNull;
  }

  Subject? findSubjectByTitle(String title) {
    return semester8Subjects.where((s) => s.title == title).firstOrNull;
  }

  Future<Subject?> getLastStudiedSubject() async {
    final code = await _dbHelper.getLastStudied();
    if (code == null) return null;
    return findSubjectByCode(code);
  }

  Future<void> setLastStudied(String subjectCode) {
    return _dbHelper.setLastStudied(subjectCode);
  }

  Future<List<StudyFile>> getFilesBySubject(String subjectCode) async {
    final rows = await _dbHelper.getFilesBySubject(subjectCode);
    return rows.map(StudyFile.fromMap).toList();
  }

  Future<int> addFile(StudyFile file) {
    return _dbHelper.insertFile(file.toMap());
  }

  Future<int> deleteFile(int id) {
    return _dbHelper.deleteFile(id);
  }

  Future<List<StudyEvent>> getEvents() async {
    final rows = await _dbHelper.getEvents();
    return rows.map(StudyEvent.fromMap).toList();
  }

  Future<int> addEvent(StudyEvent event) {
    return _dbHelper.insertEvent(event.toMap());
  }

  Future<int> deleteEvent(int id) {
    return _dbHelper.deleteEvent(id);
  }
}
