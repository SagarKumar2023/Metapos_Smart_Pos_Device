import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/dashboard_working_controller.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/pay_now_dialog/pay_now_dialog_controller.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/add_customer/add_new_customer/business_field/business_field_model_for_selectedCustomer/business_field_model_for_selectedCustomer.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/add_customer/add_new_customer/individual_fields/individual_fields_model_for_selectedCustomer/individual_fields_model_for_selectedCustomer.dart';
import 'package:metapos_mini/utils/Hive_utils/HiveBoxes.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/add_extras_hive_model_for_cart/add_extras_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/deal_hive_model_for_cart/deal_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/halfNHalf_hive_model_for_cart/halfNHalf_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/order_details_hive_model_for_order_list/order_details_hive_model_for_order_list.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/otherData_hive_model_for_cart/otherData_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/specialDeal_hive_model_for_cart/specialDeal_hive_model_for_cart.dart';

class HoldCustomerDetailsBeforePayNowController extends ChangeNotifier {
  dynamic _orderCustomerDetails;
  String _orderType = '';
  String _paymentMethod = '';
  List<AddExtrasHiveModelForCart> _extrasItem = [];
  List<OtherDataHiveModelForCart> _otherItem = [];
  List<HalfNHalfModelForCart> _halfNHalfItem = [];
  List<SpecialDealHiveModelForCart> _specialDealItem = [];
  List<DealHiveModelForCart> _dealItem = [];

  // Bill calculation fields
  double _subtotal = 0.0;
  double _discountAmount = 0.0;
  String _discountLabel = '';
  double _couponAmount = 0.0;
  String _couponCode = '';
  double _tax = 0.0;
  double _gst = 0.0;
  double _posSurcharge = 0.0;
  double _totalPayable = 0.0;

  // Getters
  dynamic get orderCustomerDetails => _orderCustomerDetails;
  String get orderType => _orderType;
  String get paymentMethod => _paymentMethod;
  List<AddExtrasHiveModelForCart> get extrasItem => _extrasItem;
  List<OtherDataHiveModelForCart> get otherItem => _otherItem;
  List<HalfNHalfModelForCart> get halfNHalfItem => _halfNHalfItem;
  List<SpecialDealHiveModelForCart> get specialDealItem => _specialDealItem;
  List<DealHiveModelForCart> get dealItem => _dealItem;

  double get subtotal => _subtotal;
  double get discountAmount => _discountAmount;
  String get discountLabel => _discountLabel;
  double get couponAmount => _couponAmount;
  String get couponCode => _couponCode;
  double get tax => _tax;
  double get gst => _gst;
  double get posSurcharge => _posSurcharge;
  double get totalPayable => _totalPayable;

  // Setters
  void setOrderCustomerDetails(dynamic details) {
    _orderCustomerDetails = details;
    notifyListeners();
  }

  void setOrderType(String type) {
    _orderType = type;
    notifyListeners();
  }

  void setPaymentMethod(String method) {
    _paymentMethod = method;
    notifyListeners();
  }

  void setExtrasItem(List<AddExtrasHiveModelForCart> items) {
    _extrasItem = items;
    notifyListeners();
  }

  void setOtherItem(List<OtherDataHiveModelForCart> items) {
    _otherItem = items;
    notifyListeners();
  }

  void setHalfNHalfItem(List<HalfNHalfModelForCart> items) {
    _halfNHalfItem = items;
    notifyListeners();
  }

  void setSpecialDealItem(List<SpecialDealHiveModelForCart> items) {
    _specialDealItem = items;
    notifyListeners();
  }

  void setDealItem(List<DealHiveModelForCart> items) {
    _dealItem = items;
    notifyListeners();
  }

  void setBillDetails({
    required double subtotal,
    required double discountAmount,
    required String discountLabel,
    required double couponAmount,
    required String couponCode,
    required double tax,
    required double gst,
    required double posSurcharge,
    required double totalPayable,
  }) {
    _subtotal = subtotal;
    _discountAmount = discountAmount;
    _discountLabel = discountLabel;
    _couponAmount = couponAmount;
    _couponCode = couponCode;
    _tax = tax;
    _gst = gst;
    _posSurcharge = posSurcharge;
    _totalPayable = totalPayable;
    notifyListeners();
  }

  Future<void> finalizeCheckout({
    required DashboardWorkingController dashboardController,
    required PayNowDialogController payNowController,
  }) async {
    final DateTime now = DateTime.now();
    // Generating 7-digit order ID
    final String orderId = "P-${(Random().nextInt(9000000) + 1000000)}";
    final String formattedDate = DateFormat('dd MMM, yyyy').format(now);
    final String formattedTime = DateFormat('hh:mm a').format(now);
    final String platform = kIsWeb ? "WEBSITE" : "POS";

    IndividualFieldsModelForSelectedCustomer? activeIndividual;
    BusinessFieldModelForSelectedCustomer? activeBusiness;
    String customerName = "Walk-in Customer";

    if (_orderCustomerDetails is IndividualFieldsModelForSelectedCustomer) {
      activeIndividual = _orderCustomerDetails;
      customerName = activeIndividual!.name;
    } else if (_orderCustomerDetails is BusinessFieldModelForSelectedCustomer) {
      activeBusiness = _orderCustomerDetails;
      customerName = activeBusiness!.businessName;
    }

    final newOrder = OrderListHiveModel(
      orderId: orderId,
      orderDate: formattedDate,
      orderTime: formattedTime,
      orderCustomerName: customerName,
      orderType: _orderType,
      paymentMethod: _paymentMethod,
      selectedIndividual: activeIndividual,
      selectedBusiness: activeBusiness,
      extrasItems: List<AddExtrasHiveModelForCart>.from(_extrasItem),
      otherItems: List<OtherDataHiveModelForCart>.from(_otherItem),
      halfNHalfItems: List<HalfNHalfModelForCart>.from(_halfNHalfItem),
      specialDealItems: List<SpecialDealHiveModelForCart>.from(_specialDealItem),
      dealItems: List<DealHiveModelForCart>.from(_dealItem),
      subtotal: _subtotal,
      discountAmount: _discountAmount,
      discountLabel: _discountLabel,
      couponAmount: _couponAmount,
      couponCode: _couponCode,
      tax: _tax,
      gst: _gst,
      posSurcharge: _posSurcharge,
      totalPayable: _totalPayable,
      orderPlatform: platform,
    );

    // Save to Order List DB
    await HiveBoxes.orderListDB().add(newOrder);

    // Clear all cart boxes
    await HiveBoxes.addExtrasDB().clear();
    await HiveBoxes.otherDataCartDB().clear();
    await HiveBoxes.dealCartDB().clear();
    await HiveBoxes.specialDealCartDB().clear();
    await HiveBoxes.halfNHalfCartDB().clear();

    // Clear selected customer boxes
    await HiveBoxes.individualSelectedCustomerDB().clear();
    await HiveBoxes.businessSelectedCustomerDB().clear();

    // Reset UI states in other controllers
    dashboardController.resetUI();
    payNowController.resetSelection();

    print("✅ Order Finalized: $orderId");
    clearAll();
  }

  void clearAll() {
    _orderCustomerDetails = null;
    _orderType = '';
    _paymentMethod = '';
    _extrasItem = [];
    _otherItem = [];
    _halfNHalfItem = [];
    _specialDealItem = [];
    _dealItem = [];
    _subtotal = 0.0;
    _discountAmount = 0.0;
    _discountLabel = '';
    _couponAmount = 0.0;
    _couponCode = '';
    _tax = 0.0;
    _gst = 0.0;
    _posSurcharge = 0.0;
    _totalPayable = 0.0;
    notifyListeners();
  }
}
