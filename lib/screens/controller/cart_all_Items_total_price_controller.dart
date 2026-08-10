import 'package:flutter/material.dart';
import 'package:metapos_mini/screens/controller/deal_price_controller.dart';
import 'package:metapos_mini/screens/controller/extras_price_controller.dart';
import 'package:metapos_mini/screens/controller/halfNHalf_price__cart_controller.dart';
import 'package:metapos_mini/screens/controller/other_data_price_controller.dart';
import 'package:metapos_mini/screens/controller/special_deal_price_controller.dart';

class CartAllItemsTotalPriceController with ChangeNotifier {
  final OtherDataPriceCartController bouquetsController;
  final DealsPriceCartController dealsController;
  final SpecialDealsPriceCartController specialDealsController;
  final HalfNHalfPriceCartController halfNHalfController;

  final ExtrasPriceCartController extrasController;

  double _discountValue = 0.0;
  bool _isPercentage = true;

  // Coupon Logic
  double _couponValue = 0.0;
  bool _isCouponPercentage = true;
  String _appliedCouponCode = "";

  double get discountValue => _discountValue;
  bool get isPercentage => _isPercentage;

  double get couponValue => _couponValue;
  bool get isCouponPercentage => _isCouponPercentage;
  String get appliedCouponCode => _appliedCouponCode;

  CartAllItemsTotalPriceController({
    required this.bouquetsController,
    required this.dealsController,
    required this.specialDealsController,
    required this.halfNHalfController,
    required this.extrasController,
  }) {
    bouquetsController.addListener(_onSubControllerChanged);
    dealsController.addListener(_onSubControllerChanged);
    specialDealsController.addListener(_onSubControllerChanged);
    halfNHalfController.addListener(_onSubControllerChanged);
    extrasController.addListener(_onSubControllerChanged);
  }

  void _onSubControllerChanged() {
    notifyListeners();
  }

  @override
  void dispose() {
    bouquetsController.removeListener(_onSubControllerChanged);
    dealsController.removeListener(_onSubControllerChanged);
    specialDealsController.removeListener(_onSubControllerChanged);
    halfNHalfController.removeListener(_onSubControllerChanged);
    extrasController.removeListener(_onSubControllerChanged);
    super.dispose();
  }

  /// 🛒 Total Items Count Calculation
  int get totalItemsCount {
    final bouquets = bouquetsController.categoryQuantities.length;
    final deals = dealsController.dealsQuantities.length;
    final specialDeals = specialDealsController.specialDealsQuantities.length;
    final halfNHalf = halfNHalfController.halfNHalfQuantities.length;
    final extras = extrasController.extrasQuantities.length;

    return bouquets + deals + specialDeals + halfNHalf + extras;
  }

  /// 💵 1. Subtotal Calculation
  double get subtotalPrice {
    final bouquets = bouquetsController.categoryGrandTotal;
    final deals = dealsController.dealsGrandTotal;
    final specialDeals = specialDealsController.specialDealsAllItemsTotal;
    final extras = extrasController.extrasGrandTotal;

    // Half & Half total logic map execution safely
    final halfNHalf = halfNHalfController.halfNHalfItemTotals.fold(
        0.0, (sum, item) => sum + (double.tryParse(item.toString()) ?? 0.0));

    return bouquets + deals + specialDeals + halfNHalf + extras;
  }

  /// 🏷️ 2. Custom Discount Amount Calculation
  double get customDiscountAmount {
    if (_isPercentage) {
      return subtotalPrice * (_discountValue / 100);
    } else {
      return _discountValue;
    }
  }

  /// 🎟️ 3. Coupon Discount Amount Calculation
  double get couponDiscountAmount {
    if (_isCouponPercentage) {
      return subtotalPrice * (_couponValue / 100);
    } else {
      return _couponValue;
    }
  }

  /// 📉 4. Amount after all Discounts
  double get amountAfterDiscount => subtotalPrice - customDiscountAmount - couponDiscountAmount;

  /// ⚡ 5. POS Charge Calculation (10% of discounted amount)
  double get posCharge => amountAfterDiscount * 0.10;

  /// 💰 6. Payable Amount / Grand Total
  double get payableAmount => amountAfterDiscount + posCharge;

  /// 🚀 Apply Custom Discount
  void setDiscount(double value, bool isPercentage) {
    _discountValue = value;
    _isPercentage = isPercentage;
    notifyListeners();
  }

  void clearDiscount() {
    _discountValue = 0.0;
    _isPercentage = true;
    notifyListeners();
  }

  /// 🎟️ Apply Coupon
  void setCoupon(String code, double value, bool isPercentage) {
    _appliedCouponCode = code;
    _couponValue = value;
    _isCouponPercentage = isPercentage;
    notifyListeners();
  }

  void clearCoupon() {
    _appliedCouponCode = "";
    _couponValue = 0.0;
    _isCouponPercentage = true;
    notifyListeners();
  }
}
