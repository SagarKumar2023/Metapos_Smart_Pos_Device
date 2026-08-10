import 'package:hive/hive.dart';
part 'individual_field_model.g.dart'; // Run build_runner command to generate this file

@HiveType(typeId: 6)
class IndividualFieldModel extends HiveObject {
  // ==========================================
  // 1. CUSTOMER INFORMATION (MATCHING LAYOUT)
  // ==========================================
  @HiveField(0)
  String name;

  @HiveField(1)
  String phone;

  @HiveField(2)
  String email;

  @HiveField(3)
  String city;

  @HiveField(4)
  String state;

  @HiveField(5)
  String pinCode;

  @HiveField(6)
  String altPhone;

  @HiveField(7)
  String address;

  IndividualFieldModel({
    required this.name,
    required this.phone,
    this.email = '',
    this.city = '',
    this.state = '',
    this.pinCode = '',
    this.altPhone = '',
    this.address = '',
  });

  /// Method to update fields dynamically.
  /// Passing null for any argument will preserve its current entry state in Hive.
  Future<void> updateIndividualDetails({
    String? updatedName,
    String? updatedPhone,
    String? updatedEmail,
    String? updatedCity,
    String? updatedState,
    String? updatedPinCode,
    String? updatedAltPhone,
    String? updatedAddress,
  }) async {
    if (updatedName != null) name = updatedName;
    if (updatedPhone != null) phone = updatedPhone;
    if (updatedEmail != null) email = updatedEmail;
    if (updatedCity != null) city = updatedCity;
    if (updatedState != null) state = updatedState;
    if (updatedPinCode != null) pinCode = updatedPinCode;
    if (updatedAltPhone != null) altPhone = updatedAltPhone;
    if (updatedAddress != null) address = updatedAddress;

    await save(); // Persist changes cleanly to the local Hive Box
  }
}