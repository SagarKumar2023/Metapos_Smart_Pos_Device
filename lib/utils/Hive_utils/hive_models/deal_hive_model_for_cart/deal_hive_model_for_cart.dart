import 'package:hive/hive.dart';
part 'deal_hive_model_for_cart.g.dart';

@HiveType(typeId: 2)
class DealHiveModelForCart extends HiveObject {
  @HiveField(0)
  int dealId;

  @HiveField(1)
  String dealName;

  @HiveField(2)
  String dealDesc;

  @HiveField(3)
  String dealPrice;

  @HiveField(4)
  List<String> dealType;

  @HiveField(5)
  List<String> dealNoOfItems;

  @HiveField(6)
  List<String?> selectedDealFood;

  @HiveField(7)
  String? addAndEditItemCount;

  @HiveField(8)
  String? addAndEditNote;

  @HiveField(9)
  List<String>? variantName;

  DealHiveModelForCart({
    required this.dealId,
    required this.dealName,
    required this.dealDesc,
    required this.dealType,
    required this.selectedDealFood,
    required this.dealNoOfItems,
    required this.dealPrice,
    this.addAndEditItemCount = "1",
    this.addAndEditNote,
    required this.variantName,
  });

  /// Method to update transaction items dynamically like dealType and selectedDealFood.
  /// Passing null for any argument will preserve its current entry state in Hive.
  Future<void> updateDealDetails({
    List<String>? updatedDealType,
    List<String?>? updatedSelectedDealFood,
    List<String>? updatedDealNoOfItems,
    String? updatedDealPrice,
  }) async {
    if (updatedDealType != null) dealType = updatedDealType;
    if (updatedSelectedDealFood != null) selectedDealFood = updatedSelectedDealFood;
    if (updatedDealNoOfItems != null) dealNoOfItems = updatedDealNoOfItems;
    if (updatedDealPrice != null) dealPrice = updatedDealPrice;

    await save(); // Persist changes cleanly to the local Hive Box
  }

  // 1. Method for real-time update of item count
  Future<void> updateItemCount(String newCount) async {
    addAndEditItemCount = newCount;
    await save(); // Locally database me save kar dega
  }

  // 2. Method for add and edit note
  Future<void> updateNote(String newNote) async {
    addAndEditNote = newNote;
    await save(); // Real-time database me note update karega
  }
}