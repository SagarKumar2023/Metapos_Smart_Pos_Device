import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:metapos_mini/models/getProductModel.dart';
import 'package:http/http.dart' as http;
import 'package:metapos_mini/utils/app_url_utils.dart';

class GetProductProvider with ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<GetProductData> _getProductData = [];
  List<GetProductData> get getProductData => _getProductData;

  Future<void> getProduct(String? catId) async {
    _isLoading = true;
    notifyListeners(); // Replaced GetX update()

    var body = {
      'category': catId ?? ''
    };

    try {
      http.Response response = await http.post(
          Uri.parse(AppUrl.getProduct),
          body: body
      );

      if (response.statusCode == 200) {
        GetProductModel getProductModel = GetProductModel.fromJson(jsonDecode(response.body));

        if (getProductModel.error == "0") {
          _getProductData.clear();
          _getProductData = getProductModel.data;

          _isLoading = false;
          notifyListeners();
        } else {
          print("API Error: ${getProductModel.message}");
          _isLoading = false;
          notifyListeners();
        }
      } else {
        print("HTTP Error Status: ${response.statusCode}");
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      print("Exception caught inside getProduct: $e");
      _isLoading = false;
      notifyListeners();
    }
  }
}