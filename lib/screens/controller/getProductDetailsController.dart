import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:metapos_mini/models/getProductDetailsModel.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/otherData_hive_model_for_cart/otherData_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/app_url_utils.dart';

/// Converted GetProductDetailsController from GetX into state-managed Provider
class GetProductDetailsProvider with ChangeNotifier {

  bool _isloading = false;
  bool get isLoading => _isloading;

  ProductDetailsData? _productDetailsData;
  ProductDetailsData? get productDetailData => _productDetailsData;

  List<VariantDataArray> _variantDataArray = [];
  List<VariantDataArray> get variantDataArray => _variantDataArray;

  List<String> _containData = [];
  List<String> get containData => _containData;

  List<AddonsDataArray> _addonDataArray = [];
  List<AddonsDataArray> get addonDataArray => _addonDataArray;

  String? _variantSelectedPrice;
  String? get variantSelectedPrice => _variantSelectedPrice;

  double _productPrice = 0.0;
  double get productPrice => _productPrice;

  double _totalAddonPrice = 0.0;
  double get totalAddonPrice => _totalAddonPrice;

  set totalAddonPrice(double value) {
    _totalAddonPrice = value;
    notifyListeners();
  }

  /// 💰 Grand total calculation = base + variant + addons
  double get totalPrice {
    final variantPrice = double.tryParse(
      _variantSelectedPrice?.replaceAll(RegExp(r'[^\d.]'), '') ?? '0',
    ) ?? 0.0;
    return variantPrice + _productPrice + _totalAddonPrice;
  }

  Future<void> getProductDetails(String? foodId, {OtherDataHiveModelForCart? cartModel}) async {
    _isloading = true;
    notifyListeners();

    var body = {
      'food': foodId ?? ''
    };

    try {
      http.Response response = await http.post(
          Uri.parse(AppUrl.getProductDetail),
          body: body
      );

      if (response.statusCode == 200) {
        GetProductDetailsModel productDetailsModel = GetProductDetailsModel.fromJson(jsonDecode(response.body));
        if (productDetailsModel.error == '0') {
          _productDetailsData = productDetailsModel.data;
          _containData = productDetailsModel.data.containsData;
          _variantDataArray = productDetailsModel.data.variantDataArray;
          _addonDataArray = productDetailsModel.data.addonsDataArray;
          _productPrice = double.tryParse(productDetailsModel.data.price) ?? 0.0;

          _isloading = false;
          if (cartModel != null) {
            syncCartDetailsForEdit(cartModel);
          } else {
            initializeVariantSelections();
          }
        } else {
          print("API Error: ${productDetailsModel.message}");
          _isloading = false;
          notifyListeners();
        }
      } else {
        print("HTTP Error: ${response.statusCode}");
        _isloading = false;
        notifyListeners();
      }
    } catch (e) {
      print("Exception caught inside getProductDetails: $e");
      _isloading = false;
      notifyListeners();
    }
  }

  void syncCartDetailsForEdit(OtherDataHiveModelForCart cartModel) {
    _variantLargeSelect = cartModel.selectedVariantLargeFoodName;
    _variantSelectedPrice = cartModel.selectedVariantLargeFoodPrice;
    _variantOptionSelect = cartModel.selectedVariantOptionFoodName;

    // Total price recalculation based on old configuration state map
    _totalAddonPrice = 0.0;
    if (cartModel.selectedAddonsList != null && _addonDataArray.isNotEmpty) {
      for (var addOnName in cartModel.selectedAddonsList!) {
        // Find addon object match inside collection safely
        final matchedAddon = _addonDataArray.firstWhereOrNull((e) => e.addonsName == addOnName);
        if (matchedAddon != null) {
          _totalAddonPrice += double.tryParse(matchedAddon.addonsPrice.toString()) ?? 0.0;
        }
      }
    }

    notifyListeners(); // Refresh state immediately across rendering nodes
  }

  /// 🟦 Selects Large variant and updates UI
  String _variantLargeSelect = '';
  String get variantLargeSelect => _variantLargeSelect;

  void variantLargeFunction(String label, String price) {
    _variantLargeSelect = label;
    _variantSelectedPrice = price;
    notifyListeners();
  }

  /// 🟨 Selects optional variant
  String? _variantOptionSelect;
  String? get variantOptionSelect => _variantOptionSelect;

  void variantOptionFunction(String? value) {
    _variantOptionSelect = value;
    notifyListeners();
  }

  /// 🟥 Selects X-Large variant
  String? _variantXLargeSelect;
  String? get variantXLargeSelect => _variantXLargeSelect;

  void variantXLargeFunction(String? value) {
    _variantXLargeSelect = value;
    notifyListeners();
  }

  /// 💡 Set base product price from server or screen param
  void setBaseProductPrice(double price) {
    _productPrice = price;
    notifyListeners();
  }

  /// 🟢 Internal variant initialization parser (Replaces GetX onInit logic maps)
  void initializeVariantSelections() {
    if (_variantDataArray.isNotEmpty) {
      // Large Variant Mapping
      final largeVariant = _variantDataArray.firstWhereOrNull((e) => e.variantName == "Large");
      if (largeVariant != null && largeVariant.variantDetail.isNotEmpty) {
        final firstDetail = largeVariant.variantDetail[0];
        _variantLargeSelect = firstDetail.name;
        _variantSelectedPrice = firstDetail.price;
      }

      // X-Large Variant Mapping
      final xlargeVariant = _variantDataArray.firstWhereOrNull((e) => e.variantName == "X-Large");
      if (xlargeVariant != null && xlargeVariant.variantDetail.isNotEmpty) {
        final firstDetail = xlargeVariant.variantDetail[0];
        _variantXLargeSelect = firstDetail.name;
        _totalAddonPrice += double.tryParse(firstDetail.price.replaceAll(RegExp(r'[^\d.]'), '')) ?? 0.0;
      }

      // Options Variant Mapping
      final optionVariant = _variantDataArray.firstWhereOrNull((e) => e.variantName == "Options");
      if (optionVariant != null && optionVariant.variantDetail.isNotEmpty) {
        final firstDetail = optionVariant.variantDetail[0];
        _variantOptionSelect = firstDetail.name;
      }
    }
    notifyListeners();
  }

  /// 🔄 Alternative cleanup hook for resetting selections manually on widget closures
  void resetSelections() {
    _variantLargeSelect = '';
    _variantSelectedPrice = null;
    _variantOptionSelect = null;
    _variantXLargeSelect = null;
    _totalAddonPrice = 0.0;
    print("Only variant data reset. _productPrice = $_productPrice");
    notifyListeners();
  }



  /// 🗑️ Native Framework lifecycle handler replacing GetX onClose()
  @override
  void dispose() {
    _variantLargeSelect = '';
    _variantSelectedPrice = null;
    _totalAddonPrice = 0.0;
    super.dispose();
  }
}

/// Helper extension block supporting baseline search lookups safely
/// if you do not have package:collection integrated into pubspec.yaml
extension FirstWhereOrNullExtension<T> on Iterable<T> {
  T? firstWhereOrNull(bool Function(T element) test) {
    for (var element in this) {
      if (test(element)) return element;
    }
    return null;
  }
}