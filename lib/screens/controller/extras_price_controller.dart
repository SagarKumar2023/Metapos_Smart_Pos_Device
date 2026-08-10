import 'package:flutter/material.dart';

class ExtrasPriceCartController with ChangeNotifier {
  // All instances of _deals have been changed to _extras
  List<int> _extrasQuantities = [];
  List<double> _extrasTotals = [];
  double _extrasGrandTotal = 0.0;

  List<int> get extrasQuantities => _extrasQuantities;
  List<double> get extrasTotals => _extrasTotals;
  double get extrasGrandTotal => _extrasGrandTotal;

  void extrasInitialize(List<dynamic> products) {
    _extrasQuantities = List.generate(products.length, (index) {
      return int.tryParse(products[index].addAndEditItemCount ?? '1') ?? 1;
    });

    _extrasTotals = List.generate(products.length, (index) {
      // Assuming you might want to change 'dealPrice' to 'extraPrice' later if your model changes,
      // but keeping it as requested for now based on your logic.
      // final price = double.tryParse(products[index].price ?? '0') ?? 0.0;
      final price = (products[index].price as num?)?.toDouble() ?? 0.0;
      return _extrasQuantities[index] * price;
    });

    _extrasCalculateGrandTotal();
    notifyListeners();
  }

  void extrasIncrement(int index, double price) {
    if (index < _extrasQuantities.length) {
      _extrasQuantities[index]++;
      _extrasTotals[index] = _extrasQuantities[index] * price;
      _extrasCalculateGrandTotal();
      notifyListeners();
    }
  }

  void extrasDecrement(int index, double price) {
    if (index < _extrasQuantities.length && _extrasQuantities[index] > 1) {
      _extrasQuantities[index]--;
      _extrasTotals[index] = _extrasQuantities[index] * price;
      _extrasCalculateGrandTotal();
      notifyListeners();
    }
  }

  void _extrasCalculateGrandTotal() {
    _extrasGrandTotal = _extrasTotals.fold(0.0, (sum, item) => sum + item);
  }
}