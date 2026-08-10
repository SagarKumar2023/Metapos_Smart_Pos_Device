import 'package:hive/hive.dart';

part 'business_field_model.g.dart'; // Run build_runner command to generate this file

@HiveType(typeId: 5)
class BusinessFieldModel extends HiveObject {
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

  BusinessFieldModel({
    required this.name,
    required this.phone,
    this.email = '',
    this.city = '',
    this.state = '',
    this.pinCode = '',
    this.altPhone = '',
    this.address = '',
    this.businessName = '',
    this.tradingName = '',
    this.businessPhone = '',
    this.businessCity = '',
    this.businessEmail = '',
    this.businessState = '',
    this.businessAbn = '',
    this.businessPincode = '',
    this.creditLimit = '',
    this.discountValue = '',
    this.discountType = '',
    this.businessAddress = '',
    this.deliveryPersonName = '',
    this.deliveryPosition = '',
    this.deliveryPhone = '',
    this.deliveryCity = '',
    this.deliveryState = '',
    this.deliveryPincode = '',
    this.deliveryAddress = '',
    this.referenceName = '',
    this.referencePhone = '',
    this.referenceAddress = '',
  });

  /// Method to update transaction items dynamically.
  /// Passing null for any argument will preserve its current entry state in Hive.
  Future<void> updateBusinessDetails({
    String? updatedName,
    String? updatedPhone,
    String? updatedEmail,
    String? updatedCity,
    String? updatedState,
    String? updatedPinCode,
    String? updatedAltPhone,
    String? updatedAddress,
    String? updatedBusinessName,
    String? updatedTradingName,
    String? updatedBusinessPhone,
    String? updatedBusinessCity,
    String? updatedBusinessEmail,
    String? updatedBusinessState,
    String? updatedBusinessAbn,
    String? updatedBusinessPincode,
    String? updatedCreditLimit,
    String? updatedDiscountValue,
    String? updatedDiscountType,
    String? updatedBusinessAddress,
    String? updatedDeliveryPersonName,
    String? updatedDeliveryPosition,
    String? updatedDeliveryPhone,
    String? updatedDeliveryCity,
    String? updatedDeliveryState,
    String? updatedDeliveryPincode,
    String? updatedDeliveryAddress,
    String? updatedReferenceName,
    String? updatedReferencePhone,
    String? updatedReferenceAddress,
  }) async {
    if (updatedName != null) name = updatedName;
    if (updatedPhone != null) phone = updatedPhone;
    if (updatedEmail != null) email = updatedEmail;
    if (updatedCity != null) city = updatedCity;
    if (updatedState != null) state = updatedState;
    if (updatedPinCode != null) pinCode = updatedPinCode;
    if (updatedAltPhone != null) altPhone = updatedAltPhone;
    if (updatedAddress != null) address = updatedAddress;

    if (updatedBusinessName != null) businessName = updatedBusinessName;
    if (updatedTradingName != null) tradingName = updatedTradingName;
    if (updatedBusinessPhone != null) businessPhone = updatedBusinessPhone;
    if (updatedBusinessCity != null) businessCity = updatedBusinessCity;
    if (updatedBusinessEmail != null) businessEmail = updatedBusinessEmail;
    if (updatedBusinessState != null) businessState = updatedBusinessState;
    if (updatedBusinessAbn != null) businessAbn = updatedBusinessAbn;
    if (updatedBusinessPincode != null) businessPincode = updatedBusinessPincode;
    if (updatedCreditLimit != null) creditLimit = updatedCreditLimit;
    if (updatedDiscountValue != null) discountValue = updatedDiscountValue;
    if (updatedDiscountType != null) discountType = updatedDiscountType;
    if (updatedBusinessAddress != null) businessAddress = updatedBusinessAddress;

    if (updatedDeliveryPersonName != null) deliveryPersonName = updatedDeliveryPersonName;
    if (updatedDeliveryPosition != null) deliveryPosition = updatedDeliveryPosition;
    if (updatedDeliveryPhone != null) deliveryPhone = updatedDeliveryPhone;
    if (updatedDeliveryCity != null) deliveryCity = updatedDeliveryCity;
    if (updatedDeliveryState != null) deliveryState = updatedDeliveryState;
    if (updatedDeliveryPincode != null) deliveryPincode = updatedDeliveryPincode;
    if (updatedDeliveryAddress != null) deliveryAddress = updatedDeliveryAddress;

    if (updatedReferenceName != null) referenceName = updatedReferenceName;
    if (updatedReferencePhone != null) referencePhone = updatedReferencePhone;
    if (updatedReferenceAddress != null) referenceAddress = updatedReferenceAddress;

    await save(); // Persist all changes cleanly to the local Hive Box
  }

  // 1. Method for real-time update of credit limit separately
  Future<void> updateCreditLimit(String newLimit) async {
    creditLimit = newLimit;
    await save();
  }

  // 2. Method for real-time update of discount configurations separately
  Future<void> updateDiscount(String newValue, String newType) async {
    discountValue = newValue;
    discountType = newType;
    await save();
  }
}