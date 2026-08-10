import 'package:flutter/material.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/otherData_hive_model_for_cart/otherData_hive_model_for_cart.dart';

class OtherDataPriceCartController with ChangeNotifier {
  List<int> _categoryQuantities = [];
  List<double> _categoryTotals = [];
  double _categoryGrandTotal = 0.0;

  List<int> get categoryQuantities => _categoryQuantities;
  List<double> get categoryTotals => _categoryTotals;
  double get categoryGrandTotal => _categoryGrandTotal;

  void categoryInitialize(int length, List<OtherDataHiveModelForCart> products) {
    if (_categoryQuantities.length == length) {
      _categoryTotals = List.generate(length, (index) {
        final qty = int.tryParse(products[index].addAndEditItemCount?.toString() ?? '1') ?? 1;
        final price = double.tryParse(products[index].itemPrice.toString()) ?? 0.0;
        _categoryQuantities[index] = qty; // Live quantities map karo
        return qty * price;
      });
      _calculateCategoryGrandTotal();
      notifyListeners();
      return;
    }

    _categoryQuantities = List.generate(length, (index) {
      return int.tryParse(products[index].addAndEditItemCount?.toString() ?? '1') ?? 1;
    });

    _categoryTotals = List.generate(length, (index) {
      final price = double.tryParse(products[index].itemPrice.toString()) ?? 0.0;
      return _categoryQuantities[index] * price;
    });
    _calculateCategoryGrandTotal();
    notifyListeners();
  }

  void categoryIncrement(int index, double price) {
    if (index < _categoryQuantities.length) {
      _categoryQuantities[index]++;
      _categoryTotals[index] = _categoryQuantities[index] * price;
      _calculateCategoryGrandTotal();
      notifyListeners();
    }
  }

  void categoryDecrement(int index, double price) {
    if (index < _categoryQuantities.length && _categoryQuantities[index] > 1) {
      _categoryQuantities[index]--;
      _categoryTotals[index] = _categoryQuantities[index] * price;
      _calculateCategoryGrandTotal();
      notifyListeners();
    }
  }

  void _calculateCategoryGrandTotal() {
    _categoryGrandTotal = _categoryTotals.fold(0.0, (sum, item) => sum + item);
  }
}