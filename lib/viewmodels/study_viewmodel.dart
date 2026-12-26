import 'package:flutter/foundation.dart';
import 'package:padhai/models/study_event.dart';
import 'package:padhai/models/subject.dart';
import 'package:padhai/repositories/study_repository.dart';
import 'package:table_calendar/table_calendar.dart';

/// ViewModel for the Study Hub screen and Study Calendar.
class StudyViewModel extends ChangeNotifier {
  final StudyRepository _repository;

  StudyViewModel({StudyRepository? repository})
    : _repository = repository ?? StudyRepository();

  String _searchQuery = '';
  List<StudyEvent> _events = [];
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  String get searchQuery => _searchQuery;
  List<StudyEvent> get events => List.unmodifiable(_events);
  DateTime get focusedDay => _focusedDay;
  DateTime? get selectedDay => _selectedDay;

  List<Subject> get filteredSubjects {
    final subjects = _repository.getSubjects();
    if (_searchQuery.isEmpty) return subjects;
    final query = _searchQuery.toLowerCase();
    return subjects
        .where(
          (s) =>
              s.title.toLowerCase().contains(query) ||
              s.subtitle.toLowerCase().contains(query),
        )
        .toList();
  }

  void updateSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  Future<void> loadEvents() async {
    _events = await _repository.getEvents();
    notifyListeners();
  }

  List<StudyEvent> getEventsForDay(DateTime day) {
    return _events.where((e) => isSameDay(e.eventDate, day)).toList();
  }

  void selectDay(DateTime selectedDay, DateTime focusedDay) {
    _selectedDay = selectedDay;
    _focusedDay = focusedDay;
    notifyListeners();
  }

  void updateFocusedDay(DateTime focusedDay) {
    _focusedDay = focusedDay;
  }

  Future<void> addEvent({required String title, required DateTime date}) async {
    await _repository.addEvent(
      StudyEvent(title: title, description: 'Study event', eventDate: date),
    );
    await loadEvents();
  }

  Future<void> deleteEvent(int id) async {
    await _repository.deleteEvent(id);
    await loadEvents();
  }
}
