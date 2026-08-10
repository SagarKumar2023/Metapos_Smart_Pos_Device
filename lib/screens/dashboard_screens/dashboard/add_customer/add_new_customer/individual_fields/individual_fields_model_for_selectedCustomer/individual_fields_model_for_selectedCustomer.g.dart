// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'individual_fields_model_for_selectedCustomer.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class IndividualFieldsModelForSelectedCustomerAdapter
    extends TypeAdapter<IndividualFieldsModelForSelectedCustomer> {
  @override
  final int typeId = 8;

  @override
  IndividualFieldsModelForSelectedCustomer read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return IndividualFieldsModelForSelectedCustomer(
      name: fields[0] as String,
      phone: fields[1] as String,
      email: fields[2] as String,
      city: fields[3] as String,
      state: fields[4] as String,
      pinCode: fields[5] as String,
      altPhone: fields[6] as String,
      address: fields[7] as String,
    );
  }

  @override
  void write(
      BinaryWriter writer, IndividualFieldsModelForSelectedCustomer obj) {
    writer
      ..writeByte(8)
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
      ..write(obj.address);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is IndividualFieldsModelForSelectedCustomerAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
