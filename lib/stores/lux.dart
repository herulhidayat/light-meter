import 'dart:math';
import 'package:flutter/foundation.dart';

class ExposureSetting {
  final double f;
  final double shutter; // detik

  ExposureSetting(this.f, this.shutter);

  String get shutterLabel {
    if (shutter >= 1) {
      return "${shutter.toStringAsFixed(1)}s";
    } else {
      int denominator = (1 / shutter).round();
      return "1/$denominator";
    }
  }

  String get fLabel => "f/${f.toStringAsFixed(1)}";
}

class LuxStore with ChangeNotifier {
  double _lux = 0;
  double _iso = 100;

  List<ExposureSetting> _options = [];
  int _currentIndex = 0;

  double get lux => _lux;
  double get iso => _iso;

  double get f => _options.isNotEmpty ? _options[_currentIndex].f : 2.8;
  double get shutter => _options.isNotEmpty ? _options[_currentIndex].shutter : 1/60;

  String get fLabel => _options.isNotEmpty ? _options[_currentIndex].fLabel : "f/2.8";
  String get shutterLabel => _options.isNotEmpty ? _options[_currentIndex].shutterLabel : "1/60";

  List<ExposureSetting> get options => _options;
  int get currentIndex => _currentIndex;

  void setIso(double value) {
    _iso = value;
    _recalculate();
    notifyListeners();
  }

  void setLux(double value) {
    _lux = value;
    _recalculate();
    notifyListeners();
  }

  void nextOption() {
    if (_options.isNotEmpty) {
      _currentIndex = (_currentIndex + 1) % _options.length;
      notifyListeners();
    }
  }

  void prevOption() {
    if (_options.isNotEmpty) {
      _currentIndex = (_currentIndex - 1 + _options.length) % _options.length;
      notifyListeners();
    }
  }

  void _recalculate() {
    _options = [];
    _currentIndex = 0;

    if (_lux <= 0 || _iso <= 0) return;

    const double K = 12.5; // konstanta light meter ISO 2720
    double ev = log(_lux * K / _iso) / ln2;

    // f-stop umum
    List<double> fStops = [1.4, 2, 2.8, 4, 5.6, 8, 11, 16, 22];
    for (var f in fStops) {
      double shutter = pow(f, 2) / pow(2, ev);

      // batasi shutter ke range kamera analog/digital umum
      if (shutter >= 1/8000 && shutter <= 30) {
        _options.add(ExposureSetting(f, shutter));
      }
    }
  }
}
