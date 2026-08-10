// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'halfNHalf_hive_model_for_cart.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HalfNHalfModelForCartAdapter extends TypeAdapter<HalfNHalfModelForCart> {
  @override
  final int typeId = 4;

  @override
  HalfNHalfModelForCart read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HalfNHalfModelForCart(
      productId: fields[0] as String,
      productName: fields[1] as String,
      totalPrice: fields[2] as String,
      productDesc: fields[3] as String,
      firstHalfSelect: fields[4] as String?,
      firstHalfSelectedName: fields[5] as String?,
      firstHalfSelectedVariant: fields[6] as String?,
      firstHalfSelectedPrice: fields[7] as String?,
      firstHalfSelectedAddons: (fields[8] as List).cast<String>(),
      firstHalfSelectedRemoveItems: (fields[9] as List).cast<String>(),
      secondHalfSelect: fields[10] as String?,
      secondHalfSelectedName: fields[11] as String?,
      secondHalfSelectedVariant: fields[12] as String?,
      secondHalfSelectedPrice: fields[13] as String?,
      secondHalfSelectedAddons: (fields[14] as List).cast<String>(),
      secondHalfSelectedRemoveItems: (fields[15] as List).cast<String>(),
      addAndEditItemCount: fields[16] as String?,
      addAndEditNote: fields[17] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, HalfNHalfModelForCart obj) {
    writer
      ..writeByte(18)
      ..writeByte(0)
      ..write(obj.productId)
      ..writeByte(1)
      ..write(obj.productName)
      ..writeByte(2)
      ..write(obj.totalPrice)
      ..writeByte(3)
      ..write(obj.productDesc)
      ..writeByte(4)
      ..write(obj.firstHalfSelect)
      ..writeByte(5)
      ..write(obj.firstHalfSelectedName)
      ..writeByte(6)
      ..write(obj.firstHalfSelectedVariant)
      ..writeByte(7)
      ..write(obj.firstHalfSelectedPrice)
      ..writeByte(8)
      ..write(obj.firstHalfSelectedAddons)
      ..writeByte(9)
      ..write(obj.firstHalfSelectedRemoveItems)
      ..writeByte(10)
      ..write(obj.secondHalfSelect)
      ..writeByte(11)
      ..write(obj.secondHalfSelectedName)
      ..writeByte(12)
      ..write(obj.secondHalfSelectedVariant)
      ..writeByte(13)
      ..write(obj.secondHalfSelectedPrice)
      ..writeByte(14)
      ..write(obj.secondHalfSelectedAddons)
      ..writeByte(15)
      ..write(obj.secondHalfSelectedRemoveItems)
      ..writeByte(16)
      ..write(obj.addAndEditItemCount)
      ..writeByte(17)
      ..write(obj.addAndEditNote);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HalfNHalfModelForCartAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
