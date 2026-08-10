// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'business_field_model_for_selectedCustomer.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class BusinessFieldModelForSelectedCustomerAdapter
    extends TypeAdapter<BusinessFieldModelForSelectedCustomer> {
  @override
  final int typeId = 7;

  @override
  BusinessFieldModelForSelectedCustomer read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BusinessFieldModelForSelectedCustomer(
      name: fields[0] as String,
      phone: fields[1] as String,
      email: fields[2] as String,
      city: fields[3] as String,
      state: fields[4] as String,
      pinCode: fields[5] as String,
      altPhone: fields[6] as String,
      address: fields[7] as String,
      businessName: fields[8] as String,
      tradingName: fields[9] as String,
      businessPhone: fields[10] as String,
      businessCity: fields[11] as String,
      businessEmail: fields[12] as String,
      businessState: fields[13] as String,
      businessAbn: fields[14] as String,
      businessPincode: fields[15] as String,
      creditLimit: fields[16] as String,
      discountValue: fields[17] as String,
      discountType: fields[18] as String,
      businessAddress: fields[19] as String,
      deliveryPersonName: fields[20] as String,
      deliveryPosition: fields[21] as String,
      deliveryPhone: fields[22] as String,
      deliveryCity: fields[23] as String,
      deliveryState: fields[24] as String,
      deliveryPincode: fields[25] as String,
      deliveryAddress: fields[26] as String,
      referenceName: fields[27] as String,
      referencePhone: fields[28] as String,
      referenceAddress: fields[29] as String,
    );
  }

  @override
  void write(BinaryWriter writer, BusinessFieldModelForSelectedCustomer obj) {
    writer
      ..writeByte(30)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.phone)
      ..writeByte(2)
      ..write(obj.email)
      ..writeByte(3)
      ..write(obj.city)
      ..writeByte(4)
      ..write(obj.state)
      ..writeByte(5)
      ..write(obj.pinCode)
      ..writeByte(6)
      ..write(obj.altPhone)
      ..writeByte(7)
      ..write(obj.address)
      ..writeByte(8)
      ..write(obj.businessName)
      ..writeByte(9)
      ..write(obj.tradingName)
      ..writeByte(10)
      ..write(obj.businessPhone)
      ..writeByte(11)
      ..write(obj.businessCity)
      ..writeByte(12)
      ..write(obj.businessEmail)
      ..writeByte(13)
      ..write(obj.businessState)
      ..writeByte(14)
      ..write(obj.businessAbn)
      ..writeByte(15)
      ..write(obj.businessPincode)
      ..writeByte(16)
      ..write(obj.creditLimit)
      ..writeByte(17)
      ..write(obj.discountValue)
      ..writeByte(18)
      ..write(obj.discountType)
      ..writeByte(19)
      ..write(obj.businessAddress)
      ..writeByte(20)
      ..write(obj.deliveryPersonName)
      ..writeByte(21)
      ..write(obj.deliveryPosition)
      ..writeByte(22)
      ..write(obj.deliveryPhone)
      ..writeByte(23)
      ..write(obj.deliveryCity)
      ..writeByte(24)
      ..write(obj.deliveryState)
      ..writeByte(25)
      ..write(obj.deliveryPincode)
      ..writeByte(26)
      ..write(obj.deliveryAddress)
      ..writeByte(27)
      ..write(obj.referenceName)
      ..writeByte(28)
      ..write(obj.referencePhone)
      ..writeByte(29)
      ..write(obj.referenceAddress);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BusinessFieldModelForSelectedCustomerAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
