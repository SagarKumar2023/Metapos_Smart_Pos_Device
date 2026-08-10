import 'package:flutter/material.dart';
import 'package:metapos_mini/models/CategoryModel.dart';
import 'package:metapos_mini/screens/controller/getProductDetailsController.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/categories_ui_screens/HalfNHalf/halfNHalf_price_controller.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/deal_hive_model_for_cart/deal_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/halfNHalf_hive_model_for_cart/halfNHalf_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/otherData_hive_model_for_cart/otherData_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/specialDeal_hive_model_for_cart/specialDeal_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/preference/pref_utils.dart';

class DashboardWorkingController with ChangeNotifier {
  // --- Selected Indexes & View States ---
  int selectedComboIndex = 0;
  int selectedDealIndex = 0;
  int selectedSpecialDealIndex = 0;
  int selectedHalfNHalfIndex = 0;
  int selectedCategoryIndex = 0;

  bool showOtherDataDetails = false;
  bool showDealDetails = false;
  bool showSpecialDealDetails = false;
  bool showHalfNHalfDetails = false;
  bool selectedCategoryManualTap = false;
  bool _billCalculationSummaryVisible = false;

  bool get billCalculationSummaryVisible => _billCalculationSummaryVisible;

  // --- Category Configurations ---
  String selectedCategory = "ALL";
  final List<String> categories = ["ALL", "Combo", "Deal", "Special", "Half/Half"];

  FoodList? selectedFoodItem;
  String _selectedOrderType = 'Dine in';
  String get selectedOrderType => _selectedOrderType;

  String _selectedCustomerName = 'Add Customer Info';
  String get selectedCustomerName => _selectedCustomerName;

  void setSelectedCustomerName(String name) {
    _selectedCustomerName = name;
    notifyListeners();
  }

  void clearSelectedCustomer() {
    _selectedCustomerName = 'Add Customer Info';
    notifyListeners();
  }

  HalfNHalfModelForCart? editingHalfNHalfCartModel;
  dynamic editingHalfNHalfCartKey;

  SpecialDealHiveModelForCart? editingSpecialDealCartModel;
  dynamic editingSpecialDealCartKey;

  DealHiveModelForCart? editingDealCartModel;
  dynamic editingDealCartKey;

  OtherDataHiveModelForCart? editingOtherDataCartModel;
  dynamic editingOtherDataCartKey;

  // --- Notifiers & Controllers Managed by UI but bound here for logic ---
  final TextEditingController searchController = TextEditingController();
  final ScrollController orderTypeScrollController = ScrollController();
  final ValueNotifier<double> scrollOffsetNotifier = ValueNotifier<double>(0.0);
  final ValueNotifier<String> currentScrollHeading = ValueNotifier<String>("ALL ITEMS");

  DashboardWorkingController() {
    searchController.addListener(() => notifyListeners());
    orderTypeScrollController.addListener(() {
      scrollOffsetNotifier.value = orderTypeScrollController.offset;
    });
  }

  void toggleBillSummary() {
    _billCalculationSummaryVisible = !_billCalculationSummaryVisible;
    notifyListeners();
  }

  void setOrderType(String type, double itemWidth) {
    _selectedOrderType = type;
    
    // Logic for scrolling moved here if needed, but better kept in UI or called from UI
    notifyListeners();
  }

  void handleCategorySelection(String category, GetProductDetailsProvider ctr, HalfNHalfPriceProvider halfPrice) {
    selectedCategory = category;
    searchController.clear();
    ctr.resetSelections();

    if (category == "ALL") {
      selectedFoodItem = null;
      showOtherDataDetails = false;
      editingOtherDataCartModel = null;
      editingOtherDataCartKey = null;
      PrefUtils.removeFoodId();
    } else if (category == "Deal") {
      showDealDetails = false;
      editingDealCartModel = null;
      editingDealCartKey = null;
    } else if (category == "Special") {
      showSpecialDealDetails = false;
      editingSpecialDealCartModel = null;
      editingSpecialDealCartKey = null;
    } else if (category == "Half/Half") {
      showSpecialDealDetails = false;
      editingHalfNHalfCartModel = null;
      editingHalfNHalfCartKey = null;
      halfPrice.clearAll();
    }
    notifyListeners();
  }

  String getCategoryCount(String categoryName) {
    switch (categoryName) {
      case "ALL": return PrefUtils.getTotalOtherFoodListString();
      case "Deal": return PrefUtils.getTotalDealFoodListString();
      case "Special": return PrefUtils.getTotalSpecialDealFoodListString();
      case "Half/Half": return PrefUtils.getTotalHalfNHalfFoodListString();
      default: return '0';
    }
  }

  void selectFoodItem(FoodList item) {
    selectedFoodItem = item;
    showOtherDataDetails = true;
    notifyListeners();
  }

  void updateComboIndex(int idx) {
    selectedComboIndex = idx;
    notifyListeners();
  }

  void updateDealSelection(int idx, bool show) {
    selectedDealIndex = idx;
    showDealDetails = show;
    notifyListeners();
  }

  void updateSpecialDealSelection(int idx, bool show) {
    selectedSpecialDealIndex = idx;
    showSpecialDealDetails = show;
    notifyListeners();
  }

  void updateHalfNHalfSelection(int idx, bool show) {
    selectedHalfNHalfIndex = idx;
    showSpecialDealDetails = show; // Using showSpecialDealDetails as per original code logic
    notifyListeners();
  }

  void setEditingOtherData(OtherDataHiveModelForCart cartItem, dynamic key) {
    selectedCategory = "ALL";
    showOtherDataDetails = true;
    editingOtherDataCartModel = cartItem;
    editingOtherDataCartKey = key;
    notifyListeners();
  }

  void clearEditingOtherData() {
    editingOtherDataCartModel = null;
    editingOtherDataCartKey = null;
    showOtherDataDetails = false;
    notifyListeners();
  }

  void setEditingHalfNHalf(HalfNHalfModelForCart cartItem, dynamic key) {
    selectedCategory = "Half/Half";
    showSpecialDealDetails = true;
    editingHalfNHalfCartModel = cartItem;
    editingHalfNHalfCartKey = key;
    notifyListeners();
  }

  void clearEditingHalfNHalf() {
    editingHalfNHalfCartModel = null;
    editingHalfNHalfCartKey = null;
    showSpecialDealDetails = false;
    notifyListeners();
  }

  void setEditingSpecialDeal(SpecialDealHiveModelForCart cartItem, dynamic key) {
    selectedCategory = "Special";
    showSpecialDealDetails = true;
    editingSpecialDealCartModel = cartItem;
    editingSpecialDealCartKey = key;
    notifyListeners();
  }

  void clearEditingSpecialDeal() {
    editingSpecialDealCartModel = null;
    editingSpecialDealCartKey = null;
    showSpecialDealDetails = false;
    notifyListeners();
  }

  void setEditingDeal(DealHiveModelForCart cartItem, dynamic key, int dealIndex) {
    selectedCategory = "Deal";
    showDealDetails = true;
    selectedDealIndex = dealIndex != -1 ? dealIndex : 0;
    editingDealCartModel = cartItem;
    editingDealCartKey = key;
    notifyListeners();
  }

  void clearEditingDeal() {
    editingDealCartModel = null;
    editingDealCartKey = null;
    showDealDetails = false;
    notifyListeners();
  }

  @override
  void dispose() {
    searchController.dispose();
    orderTypeScrollController.dispose();
    scrollOffsetNotifier.dispose();
    super.dispose();
  }

  void resetUI() {
    _selectedCustomerName = 'Add Customer Info';
    _selectedOrderType = 'Dine in';
    _billCalculationSummaryVisible = false;
    selectedCategory = "ALL";
    selectedFoodItem = null;
    showOtherDataDetails = false;
    notifyListeners();
  }
}
