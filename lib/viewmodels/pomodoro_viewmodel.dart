import 'dart:async';
import 'package:flutter/foundation.dart';

/// ViewModel managing Pomodoro study/break timer state and phase transitions.
class PomodoroViewModel extends ChangeNotifier {
  static const int studyMinutes = 25;
  static const int breakMinutes = 5;

  int _secondsRemaining = studyMinutes * 60;
  bool _isRunning = false;
  bool _isStudyPhase = true;
  int _completedSessions = 0;
  Timer? _timer;
  String? _pendingNotification;

  int get secondsRemaining => _secondsRemaining;
  bool get isRunning => _isRunning;
  bool get isStudyPhase => _isStudyPhase;
  int get completedSessions => _completedSessions;

  double get progress {
    final total = _isStudyPhase ? studyMinutes * 60 : breakMinutes * 60;
    return (total - _secondsRemaining) / total;
  }

  String get formattedTime {
    final mins = _secondsRemaining ~/ 60;
    final secs = _secondsRemaining % 60;
    return '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  String? consumeNotification() {
    final message = _pendingNotification;
    _pendingNotification = null;
    return message;
  }

  void startTimer() {
    if (_isRunning) return;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_secondsRemaining > 0) {
        _secondsRemaining--;
        notifyListeners();
      } else {
        completePhase();
      }
    });
    _isRunning = true;
    notifyListeners();
  }

  void pauseTimer() {
    _timer?.cancel();
    _isRunning = false;
    notifyListeners();
  }

  void resetTimer() {
    _timer?.cancel();
    _isRunning = false;
    _secondsRemaining = _isStudyPhase ? studyMinutes * 60 : breakMinutes * 60;
    notifyListeners();
  }

  void completePhase() {
    _timer?.cancel();
    if (_isStudyPhase) {
      _completedSessions++;
      _isStudyPhase = false;
      _secondsRemaining = breakMinutes * 60;
      _isRunning = false;
      _pendingNotification = 'Great work! Take a $breakMinutes-minute break.';
    } else {
      _isStudyPhase = true;
      _secondsRemaining = studyMinutes * 60;
      _isRunning = false;
      _pendingNotification = 'Break over! Ready for another session?';
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
