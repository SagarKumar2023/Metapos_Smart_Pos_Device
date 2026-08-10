import 'package:flutter/foundation.dart';

class HalfNHalfPriceCartController with ChangeNotifier {
  List<int> _halfNHalfQuantities = [];
  List<double> _halfNHalfItemTotals = [];

  List<int> get halfNHalfQuantities => _halfNHalfQuantities;
  List<double> get halfNHalfItemTotals => _halfNHalfItemTotals;

  void halfNHalfInitialize(int itemCount, List<dynamic> products) {
    if (_halfNHalfQuantities.length == itemCount) {
      _halfNHalfItemTotals = List.generate(itemCount, (index) {
        final qty = int.tryParse(products[index].addAndEditItemCount?.toString() ?? '1') ?? 1;
        final unitPrice = double.tryParse(products[index].totalPrice?.toString() ?? '0.0') ?? 0.0;
        _halfNHalfQuantities[index] = qty;
        return qty * unitPrice;
      });

      notifyListeners();
      return;
    }

    _halfNHalfQuantities = List.generate(itemCount, (index) => int.tryParse(products[index].addAndEditItemCount?.toString() ?? '1') ?? 1);
    _halfNHalfItemTotals = List.generate(itemCount, (index) => _halfNHalfQuantities[index] * (double.tryParse(products[index].totalPrice?.toString() ?? '0.0') ?? 0.0));

    notifyListeners();
  }

  void halfNHalfIncrement(int index, double unitPrice) {
    if (index >= _halfNHalfQuantities.length) return;
    _halfNHalfQuantities[index]++;
    _halfNHalfItemTotals[index] = _halfNHalfQuantities[index] * unitPrice;
    notifyListeners();
  }

  void halfNHalfDecrement(int index, double unitPrice) {
    if (index >= _halfNHalfQuantities.length) return;
    if (_halfNHalfQuantities[index] > 1) {
      _halfNHalfQuantities[index]--;
      _halfNHalfItemTotals[index] = _halfNHalfQuantities[index] * unitPrice;
      notifyListeners();
    }
  }
}