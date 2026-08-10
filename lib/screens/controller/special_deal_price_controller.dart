import 'package:flutter/material.dart';
class SpecialDealsPriceCartController with ChangeNotifier {
  List<int> _specialDealsQuantities = [];
  List<double> _specialDealsTotals = [];
  double _specialDealsAllItemsTotal = 0.0;

  List<int> get specialDealsQuantities => _specialDealsQuantities;
  List<double> get specialDealsTotals => _specialDealsTotals;
  double get specialDealsAllItemsTotal => _specialDealsAllItemsTotal;

  /// Keeps internal tracking metrics purely driven by the underlying database list source
  void specialDealsInitialize(List<dynamic> products) {
    _specialDealsQuantities = List.generate(products.length, (index) {
      return int.tryParse(products[index].addAndEditItemCount ?? '1') ?? 1;
    });

    _specialDealsTotals = List.generate(products.length, (index) {
      final price = double.tryParse(products[index].dealPrice ?? '0') ?? 0.0;
      return _specialDealsQuantities[index] * price;
    });

    _specialDealsCalculateAllItemsTotal();
    notifyListeners();
  }

  void specialDealsIncrement(int index, double price) {
    if (index < _specialDealsQuantities.length) {
      _specialDealsQuantities[index]++;
      _specialDealsTotals[index] = _specialDealsQuantities[index] * price;
      _specialDealsCalculateAllItemsTotal();
      notifyListeners();
    }
  }

  void specialDealsDecrement(int index, double price) {
    if (index < _specialDealsQuantities.length && _specialDealsQuantities[index] > 1) {
      _specialDealsQuantities[index]--;
      _specialDealsTotals[index] = _specialDealsQuantities[index] * price;
      _specialDealsCalculateAllItemsTotal();
      notifyListeners();
    }
  }

  void _specialDealsCalculateAllItemsTotal() {
    _specialDealsAllItemsTotal = _specialDealsTotals.fold(0.0, (sum, item) => sum + item);
  }
}