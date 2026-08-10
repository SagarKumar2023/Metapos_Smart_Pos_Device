import 'package:hive/hive.dart';

// Make sure to run: flutter packages pub run build_runner build
part 'add_extras_hive_model_for_cart.g.dart';

@HiveType(typeId: 9)
class AddExtrasHiveModelForCart extends HiveObject {
  @HiveField(0)
  String selectedType;

  @HiveField(1)
  String description;

  @HiveField(2)
  double price;

  @HiveField(3)
  int quantity;

  // New fields added here
  @HiveField(4)
  String? addAndEditItemCount;

  @HiveField(5)
  String? addAndEditNote;

  AddExtrasHiveModelForCart({
    this.selectedType = "FOOD",
    required this.description,
    required this.price,
    required this.quantity,
    this.addAndEditItemCount,
    this.addAndEditNote,
  });

  // 1. Method for real-time update of item count
  Future<void> updateItemCount(String newCount) async {
    if (addAndEditItemCount == newCount) return;

    addAndEditItemCount = newCount;

    // HiveObject ka built-in save method database ko instantly update kar dega
    await save();
  }

  // 2. Method for add and edit note
  Future<void> updateNote(String newNote) async {
    if (addAndEditNote == newNote) return;

    addAndEditNote = newNote;
    await save();
  }
}