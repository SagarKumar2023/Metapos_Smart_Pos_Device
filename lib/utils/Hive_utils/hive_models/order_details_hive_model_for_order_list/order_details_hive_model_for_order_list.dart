import 'package:hive/hive.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/add_customer/add_new_customer/business_field/business_field_model_for_selectedCustomer/business_field_model_for_selectedCustomer.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/add_customer/add_new_customer/individual_fields/individual_fields_model_for_selectedCustomer/individual_fields_model_for_selectedCustomer.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/add_extras_hive_model_for_cart/add_extras_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/deal_hive_model_for_cart/deal_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/halfNHalf_hive_model_for_cart/halfNHalf_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/otherData_hive_model_for_cart/otherData_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/specialDeal_hive_model_for_cart/specialDeal_hive_model_for_cart.dart';

part 'order_details_hive_model_for_order_list.g.dart';

@HiveType(typeId: 10)
class OrderListHiveModel extends HiveObject {
  @HiveField(0)
  final String orderId;

  @HiveField(1)
  final String orderDate;

  @HiveField(2)
  final String orderTime;

  @HiveField(3)
  final String orderCustomerName;

  @HiveField(4)
  final String orderType;

  @HiveField(5)
  final String paymentMethod;

  @HiveField(6)
  final IndividualFieldsModelForSelectedCustomer? selectedIndividual;

  @HiveField(7)
  final BusinessFieldModelForSelectedCustomer? selectedBusiness;

  @HiveField(8)
  final List<AddExtrasHiveModelForCart> extrasItems;

  @HiveField(9)
  final List<OtherDataHiveModelForCart> otherItems;

  @HiveField(10)
  final List<HalfNHalfModelForCart> halfNHalfItems;

  @HiveField(11)
  final List<SpecialDealHiveModelForCart> specialDealItems;

  @HiveField(12)
  final List<DealHiveModelForCart> dealItems;

  @HiveField(13)
  final double subtotal;

  @HiveField(14)
  final double discountAmount;

  @HiveField(15)
  final String discountLabel;

  @HiveField(16)
  final double couponAmount;

  @HiveField(17)
  final String couponCode;

  @HiveField(18)
  final double tax;

  @HiveField(19)
  final double gst;

  @HiveField(20)
  final double posSurcharge;

  @HiveField(21)
  final double totalPayable;

  @HiveField(22)
  final String orderPlatform;

  OrderListHiveModel({
    required this.orderId,
    required this.orderDate,
    required this.orderTime,
    required this.orderCustomerName,
    required this.orderType,
    required this.paymentMethod,
    this.selectedIndividual,
    this.selectedBusiness,
    required this.extrasItems,
    required this.otherItems,
    required this.halfNHalfItems,
    required this.specialDealItems,
    required this.dealItems,
    required this.subtotal,
    required this.discountAmount,
    required this.discountLabel,
    required this.couponAmount,
    required this.couponCode,
    required this.tax,
    required this.gst,
    required this.posSurcharge,
    required this.totalPayable,
    required this.orderPlatform,
  });
}
