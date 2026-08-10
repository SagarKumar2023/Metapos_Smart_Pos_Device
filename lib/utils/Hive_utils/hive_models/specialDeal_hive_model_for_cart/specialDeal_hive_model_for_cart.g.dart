// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'specialDeal_hive_model_for_cart.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SpecialDealHiveModelForCartAdapter
    extends TypeAdapter<SpecialDealHiveModelForCart> {
  @override
  final int typeId = 3;

  @override
  SpecialDealHiveModelForCart read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SpecialDealHiveModelForCart(
      dealId: fields[0] as int,
      dealName: fields[1] as String,
      dealDesc: fields[2] as String,
      dealType: (fields[4] as List).cast<String>(),
      selectedDealFood: (fields[5] as List).cast<String?>(),
      dealPrice: fields[3] as String,
      dealNumberOfItem: (fields[6] as List).cast<String>(),
      addAndEditItemCount: fields[7] as String?,
      addAndEditNote: fields[8] as String?,
      variantName: (fields[9] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, SpecialDealHiveModelForCart obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.dealId)
      ..writeByte(1)
      ..write(obj.dealName)
      ..writeByte(2)
      ..write(obj.dealDesc)
      ..writeByte(3)
      ..write(obj.dealPrice)
      ..writeByte(4)
      ..write(obj.dealType)
      ..writeByte(5)
      ..write(obj.selectedDealFood)
      ..writeByte(6)
      ..write(obj.dealNumberOfItem)
      ..writeByte(7)
      ..write(obj.addAndEditItemCount)
      ..writeByte(8)
      ..write(obj.addAndEditNote)
      ..writeByte(9)
      ..write(obj.variantName);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SpecialDealHiveModelForCartAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
