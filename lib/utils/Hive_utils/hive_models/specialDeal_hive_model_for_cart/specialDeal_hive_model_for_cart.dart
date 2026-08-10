import 'package:hive/hive.dart';
part 'specialDeal_hive_model_for_cart.g.dart';

@HiveType(typeId: 3)
class SpecialDealHiveModelForCart extends HiveObject {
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
  List<String?> selectedDealFood;

  @HiveField(6)
  List<String> dealNumberOfItem;

  @HiveField(7)
  String? addAndEditItemCount;

  @HiveField(8)
  String? addAndEditNote;

  @HiveField(9)
  List<String> variantName;

  SpecialDealHiveModelForCart({
    required this.dealId,
    required this.dealName,
    required this.dealDesc,
    required this.dealType,
    required this.selectedDealFood,
    required this.dealPrice,
    required this.dealNumberOfItem,
    this.addAndEditItemCount = "1",
    this.addAndEditNote,
    required this.variantName,
  });

  /// Method to update dynamic structural fields like dealType and selectedDealFood.
  /// Passing null for any parameter will retain its current database value.
  Future<void> updateDealDetails({
    List<String>? updatedDealType,
    List<String?>? updatedSelectedDealFood,
    List<String>? updatedDealNumberOfItem,
    List<String>? updatedVariantName,
    String? updatedDealPrice,
  }) async {
    if (updatedDealType != null) dealType = updatedDealType;
    if (updatedSelectedDealFood != null) selectedDealFood = updatedSelectedDealFood;
    if (updatedDealNumberOfItem != null) dealNumberOfItem = updatedDealNumberOfItem;
    if (updatedVariantName != null) variantName = updatedVariantName;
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