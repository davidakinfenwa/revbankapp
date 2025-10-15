import 'package:flutter/material.dart';

class TabScreenNotifier extends ChangeNotifier {

  int _cpageIndex = 0;

  int get cpageIndex => _cpageIndex;
  set cpageIndex(int newIndex) {
    _cpageIndex = newIndex;
    notifyListeners();
  }

  void reset() {
    _cpageIndex = 0;
    notifyListeners();
  }
   
} 
