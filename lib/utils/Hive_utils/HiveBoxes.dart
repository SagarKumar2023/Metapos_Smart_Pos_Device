import 'package:hive/hive.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/add_customer/add_new_customer/business_field/business_field_model_for_addCustomer/business_field_model.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/add_customer/add_new_customer/business_field/business_field_model_for_selectedCustomer/business_field_model_for_selectedCustomer.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/add_customer/add_new_customer/individual_fields/individual_fields_model_for_addCustomer/individual_field_model.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/add_customer/add_new_customer/individual_fields/individual_fields_model_for_selectedCustomer/individual_fields_model_for_selectedCustomer.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/add_extras_hive_model_for_cart/add_extras_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/deal_hive_model_for_cart/deal_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/halfNHalf_hive_model_for_cart/halfNHalf_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/otherData_hive_model_for_cart/otherData_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/specialDeal_hive_model_for_cart/specialDeal_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/order_details_hive_model_for_order_list/order_details_hive_model_for_order_list.dart';
import 'HiveBoxName.dart';

class HiveBoxes{
  static Box<OtherDataHiveModelForCart> otherDataCartDB() =>Hive.box<OtherDataHiveModelForCart>(HiveBoxName.otherDataCartDB);
  static Box<DealHiveModelForCart> dealCartDB() =>Hive.box<DealHiveModelForCart>(HiveBoxName.dealCartDB);
  static Box<SpecialDealHiveModelForCart> specialDealCartDB() =>Hive.box<SpecialDealHiveModelForCart>(HiveBoxName.specialDealCartDB);
  static Box<HalfNHalfModelForCart> halfNHalfCartDB() =>Hive.box<HalfNHalfModelForCart>(HiveBoxName.halfNHalfCartDB);

  static Box<IndividualFieldModel> individualFieldDB() =>Hive.box<IndividualFieldModel>(HiveBoxName.individualFieldDB);
  static Box<BusinessFieldModel> businessFieldDB() =>Hive.box<BusinessFieldModel>(HiveBoxName.businessFieldDB);
  static Box<IndividualFieldsModelForSelectedCustomer> individualSelectedCustomerDB() => Hive.box<IndividualFieldsModelForSelectedCustomer>(HiveBoxName.individualSelectedCustomerDB);
  static Box<BusinessFieldModelForSelectedCustomer> businessSelectedCustomerDB() => Hive.box<BusinessFieldModelForSelectedCustomer>(HiveBoxName.businessSelectedCustomerDB);
  static Box<AddExtrasHiveModelForCart> addExtrasDB() => Hive.box<AddExtrasHiveModelForCart>(HiveBoxName.addExtrasDB);
  static Box<OrderListHiveModel> orderListDB() => Hive.box<OrderListHiveModel>(HiveBoxName.orderListDB);

}
