import 'package:hive/hive.dart';
part 'business_field_model_for_selectedCustomer.g.dart'; // Run build_runner command to generate this file

@HiveType(typeId: 7)
class BusinessFieldModelForSelectedCustomer extends HiveObject {
  // ==========================================
  // 1. CUSTOMER INFORMATION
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

  // ==========================================
  // 2. BUSINESS & CREDIT INFORMATION
  // ==========================================
  @HiveField(8)
  String businessName;

  @HiveField(9)
  String tradingName;

  @HiveField(10)
  String businessPhone;

  @HiveField(11)
  String businessCity;

  @HiveField(12)
  String businessEmail;

  @HiveField(13)
  String businessState;

  @HiveField(14)
  String businessAbn;

  @HiveField(15)
  String businessPincode;

  @HiveField(16)
  String creditLimit;

  @HiveField(17)
  String discountValue;

  @HiveField(18)
  String discountType; // 'percentage' or 'flat'

  @HiveField(19)
  String businessAddress;

  // ==========================================
  // 3. DELIVERY DETAILS
  // ==========================================
  @HiveField(20)
  String deliveryPersonName;

  @HiveField(21)
  String deliveryPosition;

  @HiveField(22)
  String deliveryPhone;

  @HiveField(23)
  String deliveryCity;

  @HiveField(24)
  String deliveryState;

  @HiveField(25)
  String deliveryPincode;

  @HiveField(26)
  String deliveryAddress;

  // ==========================================
  // 4. REFERENCES
  // ==========================================
  @HiveField(27)
  String referenceName;

  @HiveField(28)
  String referencePhone;

  @HiveField(29)
  String referenceAddress;

  BusinessFieldModelForSelectedCustomer({
    required this.name,
    required this.phone,
    required this.email,
    required this.city,
    required this.state,
    required this.pinCode,
    required this.altPhone,
    required this.address,

    required this.businessName,
    required this.tradingName,
    required this.businessPhone,
    required this.businessCity,
    required this.businessEmail,
    required this.businessState,
    required this.businessAbn,
    required this.businessPincode,
    required this.creditLimit,
    required this.discountValue,
    required this.discountType,
    required this.businessAddress,

    required this.deliveryPersonName,
    required this.deliveryPosition,
    required this.deliveryPhone,
    required this.deliveryCity,
    required this.deliveryState,
    required this.deliveryPincode,
    required this.deliveryAddress,

    required this.referenceName,
    required this.referencePhone,
    required this.referenceAddress,
  });
}