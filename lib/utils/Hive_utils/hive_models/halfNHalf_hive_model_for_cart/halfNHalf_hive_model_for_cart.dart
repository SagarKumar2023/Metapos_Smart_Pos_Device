import 'package:hive/hive.dart';
part 'halfNHalf_hive_model_for_cart.g.dart';

@HiveType(typeId: 4)
class HalfNHalfModelForCart extends HiveObject {

  @HiveField(0)
  String productId;

  @HiveField(1)
  String productName;

  @HiveField(2)
  String totalPrice;

  @HiveField(3)
  String productDesc;

  @HiveField(4)
  String? firstHalfSelect;

  @HiveField(5)
  String? firstHalfSelectedName;

  @HiveField(6)
  String? firstHalfSelectedVariant;

  @HiveField(7)
  String? firstHalfSelectedPrice;

  @HiveField(8)
  List<String> firstHalfSelectedAddons;

  @HiveField(9)
  List<String> firstHalfSelectedRemoveItems;

  @HiveField(10)
  String? secondHalfSelect;

  @HiveField(11)
  String? secondHalfSelectedName;

  @HiveField(12)
  String? secondHalfSelectedVariant;

  @HiveField(13)
  String? secondHalfSelectedPrice;

  @HiveField(14)
  List<String> secondHalfSelectedAddons;

  @HiveField(15)
  List<String> secondHalfSelectedRemoveItems;

  @HiveField(16)
  String? addAndEditItemCount;

  @HiveField(17)
  String? addAndEditNote;

  HalfNHalfModelForCart({
    required this.productId,
    required this.productName,
    required this.totalPrice,
    required this.productDesc,
    this.firstHalfSelect,
    this.firstHalfSelectedName,
    this.firstHalfSelectedVariant,
    this.firstHalfSelectedPrice,
    this.firstHalfSelectedAddons = const [],
    this.firstHalfSelectedRemoveItems = const [],
    this.secondHalfSelect,
    this.secondHalfSelectedName,
    this.secondHalfSelectedVariant,
    this.secondHalfSelectedPrice,
    this.secondHalfSelectedAddons = const [],
    this.secondHalfSelectedRemoveItems = const [],
    this.addAndEditItemCount = "1",
    this.addAndEditNote,
  });

  /// Method to update either the first half, second half, or both halves dynamically.
  /// If you pass null for any parameter, it will retain its previous value.
  Future<void> updateHalfDetails({
    String? firstHalfSelect,
    String? firstHalfSelectedName,
    String? firstHalfSelectedVariant,
    String? firstHalfSelectedPrice,
    List<String>? firstHalfSelectedAddons,
    List<String>? firstHalfSelectedRemoveItems,
    String? secondHalfSelect,
    String? secondHalfSelectedName,
    String? secondHalfSelectedVariant,
    String? secondHalfSelectedPrice,
    List<String>? secondHalfSelectedAddons,
    List<String>? secondHalfSelectedRemoveItems,
    String? updatedTotalPrice, // Recommended: total price can change when halves change
  }) async {
    // First Half Updates
    if (firstHalfSelect != null) this.firstHalfSelect = firstHalfSelect;
    if (firstHalfSelectedName != null) this.firstHalfSelectedName = firstHalfSelectedName;
    if (firstHalfSelectedVariant != null) this.firstHalfSelectedVariant = firstHalfSelectedVariant;
    if (firstHalfSelectedPrice != null) this.firstHalfSelectedPrice = firstHalfSelectedPrice;
    if (firstHalfSelectedAddons != null) this.firstHalfSelectedAddons = firstHalfSelectedAddons;
    if (firstHalfSelectedRemoveItems != null) this.firstHalfSelectedRemoveItems = firstHalfSelectedRemoveItems;

    // Second Half Updates
    if (secondHalfSelect != null) this.secondHalfSelect = secondHalfSelect;
    if (secondHalfSelectedName != null) this.secondHalfSelectedName = secondHalfSelectedName;
    if (secondHalfSelectedVariant != null) this.secondHalfSelectedVariant = secondHalfSelectedVariant;
    if (secondHalfSelectedPrice != null) this.secondHalfSelectedPrice = secondHalfSelectedPrice;
    if (secondHalfSelectedAddons != null) this.secondHalfSelectedAddons = secondHalfSelectedAddons;
    if (secondHalfSelectedRemoveItems != null) this.secondHalfSelectedRemoveItems = secondHalfSelectedRemoveItems;

    // Optional Total Price update
    if (updatedTotalPrice != null) this.totalPrice = updatedTotalPrice;

    // Persist to Hive box
    await save();
  }

  // 1. Method for real-time update of item count
  Future<void> updateItemCount(String newCount) async {
    addAndEditItemCount = newCount;
    await save();
  }

  // 2. Method for add and edit note
  Future<void> updateNote(String newNote) async {
    addAndEditNote = newNote;
    await save();
  }
}
