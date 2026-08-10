import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:metapos_mini/models/CategoryModel.dart';
import 'package:metapos_mini/utils/app_url_utils.dart';
import 'package:metapos_mini/utils/preference/pref_utils.dart';

class CategoryProvider with ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<Data> _data = [];
  List<Data> get dataList => _data;

  List<OtherData> _otherDataList = [];
  List<OtherData> get otherDataList => _otherDataList;

  List<ComboData> _comboDataList = [];
  List<ComboData> get comboDataList => _comboDataList;

  List<HalfNHalfData> _halfNFDataList = [];
  List<HalfNHalfData> get halfNHalfData => _halfNFDataList;

  List<SpecialDealDataList> _specialDealDataList = [];
  List<SpecialDealDataList> get specialDealDataList => _specialDealDataList;

  List<DealDataList> _dealDataList = [];
  List<DealDataList> get dealDataList => _dealDataList;

  Future<void> getAllCategoryData() async {
    _isLoading = true;
    notifyListeners(); // Swapped from GetX update()

    var body = {
      "type": "POS"
    };

    try {
      http.Response response = await http.post(
          Uri.parse(AppUrl.getCategory),
          body: body
      );
     print('${response.body}');

      if (response.statusCode == 200) {
        CategoryModel categoryModel = CategoryModel.fromJson(jsonDecode(response.body));
        if (categoryModel.error == "0") {
          // _data.clear();
          // _otherDataList.clear();
          // _comboDataList.clear();
          // _halfNFDataList.clear();
          // _dealDataList.clear();
          // _specialDealDataList.clear();

          _data.addAll(categoryModel.data);
          _otherDataList.addAll(categoryModel.otherData);
          _comboDataList.addAll(categoryModel.comboData);
          _halfNFDataList.addAll(categoryModel.halfNHalfData);
          _dealDataList.addAll(categoryModel.dealDataList);
          _specialDealDataList.addAll(categoryModel.specialDealDataList);

          PrefUtils.setTotalSpecialDealFoodListString(categoryModel.specialDealDataList.length.toString());
          PrefUtils.setTotalDealFoodListString(dealDataList.length.toString());
         // PrefUtils.setTotalOtherFoodListString(categoryModel.otherData.length.toString());
          PrefUtils.setTotalHalfNHalfFoodListString(categoryModel.halfNHalfData.length.toString());

          int otherTotalFoodCount = 0;
          for (var item in _otherDataList) {
            otherTotalFoodCount += item.foodList.length;
          }
          PrefUtils.setTotalOtherFoodListString(otherTotalFoodCount.toString());

          // int halfNHalfTotalFoodCount = 0;
          //
          // for (var item in _halfNFDataList) {
          //   if (item.foodList != null) {
          //     halfNHalfTotalFoodCount += item.foodList.length;
          //   }
          // }
          // PrefUtils.setTotalHalfNHalfFoodListString(halfNHalfTotalFoodCount.toString());

          _isLoading = false;
          notifyListeners();
        } else {
          // Handle custom API inner validation errors
          print("API Error: ${categoryModel.message}");
          _isLoading = false;
          notifyListeners();
        }
      } else {
        // Handle Server status response errors
        print("HTTP Error Code: ${response.statusCode}");
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      // Catch exceptions like network timeouts or connection dropping
      print("Exception Caught: $e");
      _isLoading = false;
      notifyListeners();
    }
  }
}