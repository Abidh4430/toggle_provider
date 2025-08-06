import 'package:flutter/material.dart';

class ToggleProvider with ChangeNotifier {
  bool _ison = false;

  bool get ison => _ison;

  void toggle() {
    _ison = !_ison;
    notifyListeners();
  }
}