import 'dart:async';
import 'package:ctoons/core/constants/search_hints.dart';
import 'package:flutter/foundation.dart';



class SearchHintProvider extends ChangeNotifier {
  static const _typeSpeed       = Duration(milliseconds: 80);
  static const _eraseSpeed      = Duration(milliseconds: 45);
  static const _pauseAfterType  = Duration(milliseconds: 1800);
  static const _pauseAfterErase = Duration(milliseconds: 400);

  String _displayText = '';
  bool   _showCursor  = true;

  String get displayText => _displayText;
  bool   get showCursor  => _showCursor;

  Timer? _animTimer;
  Timer? _cursorTimer;

  final List<String> _names = List.from(cartoonNamesForSearchBar)..shuffle();
  int _index = 0;

  SearchHintProvider() {
    _cursorTimer = Timer.periodic(
      const Duration(milliseconds: 530),
      (_) { _showCursor = !_showCursor; notifyListeners(); },
    );
    Future.delayed(const Duration(milliseconds: 600), _next);
  }

  void _next() {
    if (_index >= _names.length) { _names.shuffle(); _index = 0; }
    _type(_names[_index++]);
  }

  void _type(String word) {
    int i = 0;
    _animTimer = Timer.periodic(_typeSpeed, (t) {
      if (i < word.length) { _displayText = word.substring(0, ++i); notifyListeners(); }
      else { t.cancel(); _animTimer = Timer(_pauseAfterType, () => _erase(word)); }
    });
  }

  void _erase(String word) {
    int len = word.length;
    _animTimer = Timer.periodic(_eraseSpeed, (t) {
      if (len > 0) { _displayText = word.substring(0, --len); notifyListeners(); }
      else { t.cancel(); _animTimer = Timer(_pauseAfterErase, _next); }
    });
  }

  @override
  void dispose() {
    _animTimer?.cancel();
    _cursorTimer?.cancel();
    super.dispose();
  }
}