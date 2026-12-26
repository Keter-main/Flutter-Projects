import 'package:flutter/foundation.dart';
import 'package:padhai/models/subject.dart';
import 'package:padhai/repositories/study_repository.dart';

/// ViewModel for the Home screen.
class HomeViewModel extends ChangeNotifier {
  final StudyRepository _repository;

  HomeViewModel({StudyRepository? repository})
    : _repository = repository ?? StudyRepository();

  Subject? _lastStudiedSubject;

  Subject? get lastStudiedSubject => _lastStudiedSubject;

  Future<void> loadLastStudied() async {
    final subject = await _repository.getLastStudiedSubject();
    if (subject != null) {
      _lastStudiedSubject = subject;
      notifyListeners();
    }
  }
}
