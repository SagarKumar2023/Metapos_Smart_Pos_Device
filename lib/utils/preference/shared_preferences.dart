import 'package:shared_preferences/shared_preferences.dart';
/// initialize the main.dart file
// ignore: avoid_classes_with_only_static_members
class Prefs {

  static String foodId = 'food_id';
  static String totalOtherFoodList = 'TOFL';
  static String totalDealFoodList = 'TDFL';
  static String totalSpecialDealFoodList = 'TSDFL';
  static String totalHalfNHalfFoodList = 'THNHFL';


  static SharedPreferences? prefs;
  static Future<bool> init() async {
    prefs = await SharedPreferences.getInstance();
    return prefs != null;
  }
}