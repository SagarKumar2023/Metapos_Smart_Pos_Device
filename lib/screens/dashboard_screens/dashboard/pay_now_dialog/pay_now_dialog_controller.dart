import 'package:flutter/material.dart';

class PayNowDialogController with ChangeNotifier {
  String _selectedPaymentMethod = "";
  String get selectedPaymentMethod => _selectedPaymentMethod;

  bool _useGiftCard = false;
  bool get useGiftCard => _useGiftCard;

  bool _customAmount = false;
  bool get customAmount => _customAmount;

  bool _exactAmount = false;
  bool get exactAmount => _exactAmount;

  List<Map<String, dynamic>> _selectedDenominations = [];
  List<Map<String, dynamic>> get selectedDenominations => _selectedDenominations;

  final TextEditingController customAmountController = TextEditingController();

  void setSelectedPaymentMethod(String method) {
    _selectedPaymentMethod = method;
    notifyListeners();
  }

  void setUseGiftCard(bool value) {
    _useGiftCard = value;
    notifyListeners();
  }

  void toggleCustomAmount() {
    _customAmount = !_customAmount;
    if (_customAmount) {
      _exactAmount = false;
      _selectedDenominations.clear();
    } else {
      customAmountController.clear();
    }
    notifyListeners();
  }

  void toggleExactAmount(double payableAmount) {
    _exactAmount = !_exactAmount;
    if (_exactAmount) {
      _customAmount = false;
      customAmountController.clear();
      _selectedDenominations.clear();
    }
    notifyListeners();
  }

  void onDenominationClicked(String amountString) {
    double value = double.tryParse(amountString.replaceAll('\$', '')) ?? 0.0;
    if (value == 0.0) return;

    int existingIndex = _selectedDenominations.indexWhere((element) => element['value'] == value);

    if (existingIndex != -1) {
      _selectedDenominations[existingIndex]['qty'] += 1;
      _selectedDenominations[existingIndex]['amount'] =
          _selectedDenominations[existingIndex]['value'] * _selectedDenominations[existingIndex]['qty'];
    } else {
      _selectedDenominations.add({
        'value': value,
        'qty': 1,
        'amount': value,
      });
    }
    notifyListeners();
  }

  void removeDenomination(int index) {
    _selectedDenominations.removeAt(index);
    notifyListeners();
  }

  double getTotalPaidAmount(double payableAmount) {
    if (_exactAmount) {
      return payableAmount;
    }
    if (_customAmount) {
      double amount = double.tryParse(customAmountController.text) ?? 0.0;
      // Round to 2 decimal places
      return double.parse(amount.toStringAsFixed(2));
    }
    return _selectedDenominations.fold(0.0, (sum, item) => sum + (item['amount'] as double));
  }

  double getRemainingBalance(double payableAmount) {
    return getTotalPaidAmount(payableAmount) - payableAmount;
  }

  @override
  void dispose() {
    customAmountController.dispose();
    super.dispose();
  }

  // void resetSelection() {
  //   _selectedPaymentMethod = "";
  //   _useGiftCard = false;
  //   _customAmount = false;
  //   _exactAmount = false;
  //   _selectedDenominations.clear();
  //   customAmountController.clear();
  //
  //   // Notify UI elements to re-render to blank default state
  //   notifyListeners();
  // }


  /// _showOtherPaymentDialog working logic here
  /// Updates selected items dynamically when calculations arrive from Split Payment channels.

  // void updateFromSplitPayment(List<Map<String, dynamic>> multiSplits) {
  //   _exactAmount = false;
  //   _customAmount = false;
  //   customAmountController.clear();
  //
  //   // Assign the list parameters
  //   _selectedDenominations = List.from(multiSplits);
  //   _selectedPaymentMethod = "Split Payment";
  //
  //   notifyListeners();
  // }

  String _splitPaymentSummary = "";
  String get splitPaymentSummary => _splitPaymentSummary;

  int _splitPaymentCount = 2;
  int get splitPaymentCount => _splitPaymentCount;

  List<String> _rowPaymentMethods = ['Cash', 'Cash'];
  List<String> get rowPaymentMethods => _rowPaymentMethods;

  void updateRowPaymentMethod(int index, String method) {
    _rowPaymentMethods[index] = method;
    notifyListeners();
  }

  void addSplitRow() {
    _splitPaymentCount++;
    _rowPaymentMethods.add('Cash');
    notifyListeners();
  }

  void removeSplitRow(int index) {
    if (_splitPaymentCount > 1) {
      _splitPaymentCount--;
      _rowPaymentMethods.removeAt(index);
      notifyListeners();
    }
  }

  void decreaseSplitCount() {
    if (_splitPaymentCount > 1) {
      _splitPaymentCount--;
      _rowPaymentMethods.removeLast();
      notifyListeners();
    }
  }

  /// Updates internal fields with dynamic values calculated from the split payment window
  void updateFromSplitPayment(List<Map<String, dynamic>> multiSplits, String summaryText) {
    _exactAmount = false;
    _customAmount = false;
    customAmountController.clear();

    // Save structural list data & string representation
    _selectedDenominations = List.from(multiSplits);
    _splitPaymentSummary = summaryText;
    _selectedPaymentMethod = "Split Payment";

    notifyListeners();
  }

  // Remember to clear this field inside your existing resetSelection() function:
  void resetSelection() {
    _selectedPaymentMethod = "";
    _useGiftCard = false;
    _customAmount = false;
    _exactAmount = false;
    _splitPaymentSummary = ""; // Clear string data representation
    _selectedDenominations.clear();
    customAmountController.clear();
    notifyListeners();
  }
}

