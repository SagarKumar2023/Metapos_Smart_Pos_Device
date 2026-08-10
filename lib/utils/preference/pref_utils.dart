import 'package:metapos_mini/utils/preference/shared_preferences.dart';

// ignore: avoid_classes_with_only_static_members
class PrefUtils {

  // Updated to properly return a Future<bool> like SharedPreferences does
  static Future<bool> setFoodId(String id) async {
    return await Prefs.prefs?.setString(Prefs.foodId, id) ?? false;
  }

  static String getFoodId() {
    final String? value = Prefs.prefs?.getString(Prefs.foodId);
    return value ?? '';
  }

  /// Removes the foodId from local storage
  static Future<bool> removeFoodId() async {
    return await Prefs.prefs?.remove(Prefs.foodId) ?? false;
  }

  // TOTAL OTHER FOOD LIST
  static Future<bool> setTotalOtherFoodListString(String count) async {
    return await Prefs.prefs?.setString(Prefs.totalOtherFoodList, count) ?? false;
  }

  static String getTotalOtherFoodListString() {
    return Prefs.prefs?.getString(Prefs.totalOtherFoodList) ?? '0';
  }

  // TOTAL DEAL FOOD LIST
  static Future<bool> setTotalDealFoodListString(String count) async {
    return await Prefs.prefs?.setString(Prefs.totalDealFoodList, count) ?? false;
  }

  static String getTotalDealFoodListString() {
    return Prefs.prefs?.getString(Prefs.totalDealFoodList) ?? '0';
  }

  // TOTAL SPECIAL DEAL FOOD LIST
  static Future<bool> setTotalSpecialDealFoodListString(String count) async {
    return await Prefs.prefs?.setString(Prefs.totalSpecialDealFoodList, count) ?? false;
  }

  static String getTotalSpecialDealFoodListString() {
    return Prefs.prefs?.getString(Prefs.totalSpecialDealFoodList) ?? '0';
  }

  // TOTAL HALF N HALF FOOD LIST
  static Future<bool> setTotalHalfNHalfFoodListString(String count) async {
    return await Prefs.prefs?.setString(Prefs.totalHalfNHalfFoodList, count) ?? false;
  }

  static String getTotalHalfNHalfFoodListString() {
    return Prefs.prefs?.getString(Prefs.totalHalfNHalfFoodList) ?? '0';
  }
}