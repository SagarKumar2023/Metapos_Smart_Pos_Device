import 'package:flutter/foundation.dart';

class HalfNHalfPriceProvider extends ChangeNotifier {
  double _firstHalfBasePrice = 0.0;
  double _secondHalfBasePrice = 0.0;
  double _firstHalfAddonsTotal = 0.0;
  double _secondHalfAddonsTotal = 0.0;

  // Getters
  double get firstHalfBasePrice => _firstHalfBasePrice;
  double get secondHalfBasePrice => _secondHalfBasePrice;

  double get totalPrice {
    return _firstHalfBasePrice + _secondHalfBasePrice + _firstHalfAddonsTotal + _secondHalfAddonsTotal;
  }

  // Setters / Actions
  void setFirstHalfBasePrice(double price) {
    _firstHalfBasePrice = price;
    notifyListeners();
  }

  void setSecondHalfBasePrice(double price) {
    _secondHalfBasePrice = price;
    notifyListeners();
  }

  void addFirstHalfAddon(double price) {
    _firstHalfAddonsTotal += price;
    notifyListeners();
  }

  void removeFirstHalfAddon(double price) {
    _firstHalfAddonsTotal -= price;
    notifyListeners();
  }

  void addSecondHalfAddon(double price) {
    _secondHalfAddonsTotal += price;
    notifyListeners();
  }

  void removeSecondHalfAddon(double price) {
    _secondHalfAddonsTotal -= price;
    notifyListeners();
  }

  void clearAll() {
    _firstHalfBasePrice = 0.0;
    _secondHalfBasePrice = 0.0;
    _firstHalfAddonsTotal = 0.0;
    _secondHalfAddonsTotal = 0.0;
    notifyListeners();
  }
}
