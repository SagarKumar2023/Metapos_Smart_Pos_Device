// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'otherData_hive_model_for_cart.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class OtherDataHiveModelForCartAdapter
    extends TypeAdapter<OtherDataHiveModelForCart> {
  @override
  final int typeId = 1;

  @override
  OtherDataHiveModelForCart read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return OtherDataHiveModelForCart(
      foodId: fields[0] as int,
      selectedVariantLargeFoodName: fields[1] as String,
      selectedVariantLargeFoodPrice: fields[2] as String,
      selectedVariantOptionFoodName: fields[3] as String,
      selectedAddonsList: (fields[4] as List?)?.cast<String>(),
      selectedRemoveList: (fields[5] as List?)?.cast<String>(),
      totalPrice: fields[6] as String,
      addAndEditItemCount: fields[7] as String?,
      addAndEditNote: fields[8] as String?,
      itemName: fields[9] as String,
      itemDesc: fields[10] as String,
      itemPrice: fields[11] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, OtherDataHiveModelForCart obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.foodId)
      ..writeByte(1)
      ..write(obj.selectedVariantLargeFoodName)
      ..writeByte(2)
      ..write(obj.selectedVariantLargeFoodPrice)
      ..writeByte(3)
      ..write(obj.selectedVariantOptionFoodName)
      ..writeByte(4)
      ..write(obj.selectedAddonsList)
      ..writeByte(5)
      ..write(obj.selectedRemoveList)
      ..writeByte(6)
      ..write(obj.totalPrice)
      ..writeByte(7)
      ..write(obj.addAndEditItemCount)
      ..writeByte(8)
      ..write(obj.addAndEditNote)
      ..writeByte(9)
      ..write(obj.itemName)
      ..writeByte(10)
      ..write(obj.itemDesc)
      ..writeByte(11)
      ..write(obj.itemPrice);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OtherDataHiveModelForCartAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
