import 'package:flutter/foundation.dart';

/// ViewModel managing active tab state in the main bottom navigation shell.
class MainWrapperViewModel extends ChangeNotifier {
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  void switchToTab(int index) {
    if (_currentIndex == index) return;
    _currentIndex = index;
    notifyListeners();
  }
}
