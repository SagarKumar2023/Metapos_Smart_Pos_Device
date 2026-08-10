// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_details_hive_model_for_order_list.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class OrderListHiveModelAdapter extends TypeAdapter<OrderListHiveModel> {
  @override
  final int typeId = 10;

  @override
  OrderListHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return OrderListHiveModel(
      orderId: fields[0] as String,
      orderDate: fields[1] as String,
      orderTime: fields[2] as String,
      orderCustomerName: fields[3] as String,
      orderType: fields[4] as String,
      paymentMethod: fields[5] as String,
      selectedIndividual:
          fields[6] as IndividualFieldsModelForSelectedCustomer?,
      selectedBusiness: fields[7] as BusinessFieldModelForSelectedCustomer?,
      extrasItems: (fields[8] as List).cast<AddExtrasHiveModelForCart>(),
      otherItems: (fields[9] as List).cast<OtherDataHiveModelForCart>(),
      halfNHalfItems: (fields[10] as List).cast<HalfNHalfModelForCart>(),
      specialDealItems:
          (fields[11] as List).cast<SpecialDealHiveModelForCart>(),
      dealItems: (fields[12] as List).cast<DealHiveModelForCart>(),
      subtotal: fields[13] as double,
      discountAmount: fields[14] as double,
      discountLabel: fields[15] as String,
      couponAmount: fields[16] as double,
      couponCode: fields[17] as String,
      tax: fields[18] as double,
      gst: fields[19] as double,
      posSurcharge: fields[20] as double,
      totalPayable: fields[21] as double,
      orderPlatform: fields[22] as String,
    );
  }

  @override
  void write(BinaryWriter writer, OrderListHiveModel obj) {
    writer
      ..writeByte(23)
      ..writeByte(0)
      ..write(obj.orderId)
      ..writeByte(1)
      ..write(obj.orderDate)
      ..writeByte(2)
      ..write(obj.orderTime)
      ..writeByte(3)
      ..write(obj.orderCustomerName)
      ..writeByte(4)
      ..write(obj.orderType)
      ..writeByte(5)
      ..write(obj.paymentMethod)
      ..writeByte(6)
      ..write(obj.selectedIndividual)
      ..writeByte(7)
      ..write(obj.selectedBusiness)
      ..writeByte(8)
      ..write(obj.extrasItems)
      ..writeByte(9)
      ..write(obj.otherItems)
      ..writeByte(10)
      ..write(obj.halfNHalfItems)
      ..writeByte(11)
      ..write(obj.specialDealItems)
      ..writeByte(12)
      ..write(obj.dealItems)
      ..writeByte(13)
      ..write(obj.subtotal)
      ..writeByte(14)
      ..write(obj.discountAmount)
      ..writeByte(15)
      ..write(obj.discountLabel)
      ..writeByte(16)
      ..write(obj.couponAmount)
      ..writeByte(17)
      ..write(obj.couponCode)
      ..writeByte(18)
      ..write(obj.tax)
      ..writeByte(19)
      ..write(obj.gst)
      ..writeByte(20)
      ..write(obj.posSurcharge)
      ..writeByte(21)
      ..write(obj.totalPayable)
      ..writeByte(22)
      ..write(obj.orderPlatform);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OrderListHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
