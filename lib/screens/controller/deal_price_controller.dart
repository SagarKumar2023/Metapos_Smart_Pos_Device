import 'package:flutter/material.dart';

class DealsPriceCartController with ChangeNotifier {
  List<int> _dealsQuantities = [];
  List<double> _dealsTotals = [];
  double _dealsGrandTotal = 0.0;

  List<int> get dealsQuantities => _dealsQuantities;
  List<double> get dealsTotals => _dealsTotals;
  double get dealsGrandTotal => _dealsGrandTotal;

  void dealsInitialize(List<dynamic> products) {
    _dealsQuantities = List.generate(products.length, (index) {
      return int.tryParse(products[index].addAndEditItemCount ?? '1') ?? 1;
    });

    _dealsTotals = List.generate(products.length, (index) {
      final price = double.tryParse(products[index].dealPrice ?? '0') ?? 0.0;
      return _dealsQuantities[index] * price;
    });

    _dealsCalculateGrandTotal();
    notifyListeners();
  }

  void dealsIncrement(int index, double price) {
    if (index < _dealsQuantities.length) {
      _dealsQuantities[index]++;
      _dealsTotals[index] = _dealsQuantities[index] * price;
      _dealsCalculateGrandTotal();
      notifyListeners();
    }
  }

  void dealsDecrement(int index, double price) {
    if (index < _dealsQuantities.length && _dealsQuantities[index] > 1) {
      _dealsQuantities[index]--;
      _dealsTotals[index] = _dealsQuantities[index] * price;
      _dealsCalculateGrandTotal();
      notifyListeners();
    }
  }

  void _dealsCalculateGrandTotal() {
    _dealsGrandTotal = _dealsTotals.fold(0.0, (sum, item) => sum + item);
  }
}