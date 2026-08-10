// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_extras_hive_model_for_cart.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AddExtrasHiveModelForCartAdapter
    extends TypeAdapter<AddExtrasHiveModelForCart> {
  @override
  final int typeId = 9;

  @override
  AddExtrasHiveModelForCart read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AddExtrasHiveModelForCart(
      selectedType: fields[0] as String,
      description: fields[1] as String,
      price: fields[2] as double,
      quantity: fields[3] as int,
      addAndEditItemCount: fields[4] as String?,
      addAndEditNote: fields[5] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, AddExtrasHiveModelForCart obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.selectedType)
      ..writeByte(1)
      ..write(obj.description)
      ..writeByte(2)
      ..write(obj.price)
      ..writeByte(3)
      ..write(obj.quantity)
      ..writeByte(4)
      ..write(obj.addAndEditItemCount)
      ..writeByte(5)
      ..write(obj.addAndEditNote);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AddExtrasHiveModelForCartAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
