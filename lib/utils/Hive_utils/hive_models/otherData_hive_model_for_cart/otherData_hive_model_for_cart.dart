import 'package:hive/hive.dart';
part 'otherData_hive_model_for_cart.g.dart';

@HiveType(typeId: 1)
class OtherDataHiveModelForCart extends HiveObject {
  @HiveField(0)
  int foodId;

  @HiveField(1)
  String selectedVariantLargeFoodName;

  @HiveField(2)
  String selectedVariantLargeFoodPrice;

  @HiveField(3)
  String selectedVariantOptionFoodName;

  @HiveField(4)
  List<String>? selectedAddonsList;

  @HiveField(5)
  List<String>? selectedRemoveList;

  @HiveField(6)
  String totalPrice;

  @HiveField(7)
  String? addAndEditItemCount;

  @HiveField(8)
  String? addAndEditNote;

  @HiveField(9)
  String itemName;

  @HiveField(10)
  String itemDesc;

  @HiveField(11)
  String? itemPrice;

  OtherDataHiveModelForCart({
    required this.foodId,
    required this.selectedVariantLargeFoodName,
    required this.selectedVariantLargeFoodPrice,
    required this.selectedVariantOptionFoodName,
    this.selectedAddonsList,
    this.selectedRemoveList,
    required this.totalPrice,
    this.addAndEditItemCount = "1",
    this.addAndEditNote,
    required this.itemName,
    required this.itemDesc,
    this.itemPrice
  });

  /// Method to update transaction items dynamically like variants, addons, and pricing.
  /// Passing null for any argument will preserve its current state in Hive.
  Future<void> updateItemDetails({
    String? updatedVariantLargeFoodName,
    String? updatedVariantLargeFoodPrice,
    String? updatedVariantOptionFoodName,
    List<String>? updatedAddonsList,
    List<String>? updatedRemoveList,
    String? updatedTotalPrice,
  }) async {
    if (updatedVariantLargeFoodName != null) selectedVariantLargeFoodName = updatedVariantLargeFoodName;
    if (updatedVariantLargeFoodPrice != null) selectedVariantLargeFoodPrice = updatedVariantLargeFoodPrice;
    if (updatedVariantOptionFoodName != null) selectedVariantOptionFoodName = updatedVariantOptionFoodName;
    if (updatedAddonsList != null) selectedAddonsList = updatedAddonsList;
    if (updatedRemoveList != null) selectedRemoveList = updatedRemoveList;
    if (updatedTotalPrice != null) totalPrice = updatedTotalPrice;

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