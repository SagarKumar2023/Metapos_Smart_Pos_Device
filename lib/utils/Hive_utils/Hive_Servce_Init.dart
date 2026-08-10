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
import 'package:path_provider/path_provider.dart';
import 'HiveBoxName.dart';


class HiveServiceInit {
  static Future<void> init() async {
    final directory = await getApplicationDocumentsDirectory();
    Hive.init(directory.path);

    // Register Adapters
    Hive.registerAdapter(OtherDataHiveModelForCartAdapter());
    Hive.registerAdapter(DealHiveModelForCartAdapter());
    Hive.registerAdapter(SpecialDealHiveModelForCartAdapter());
    Hive.registerAdapter(HalfNHalfModelForCartAdapter());

    Hive.registerAdapter(IndividualFieldModelAdapter());
    Hive.registerAdapter(BusinessFieldModelAdapter());
    Hive.registerAdapter(IndividualFieldsModelForSelectedCustomerAdapter());
    Hive.registerAdapter(BusinessFieldModelForSelectedCustomerAdapter());
   Hive.registerAdapter(AddExtrasHiveModelForCartAdapter());
   Hive.registerAdapter(OrderListHiveModelAdapter());

    // Open Boxes
    await Hive.openBox<OtherDataHiveModelForCart>(HiveBoxName.otherDataCartDB);
    await Hive.openBox<DealHiveModelForCart>(HiveBoxName.dealCartDB);
    await Hive.openBox<SpecialDealHiveModelForCart>(HiveBoxName.specialDealCartDB);
    await Hive.openBox<HalfNHalfModelForCart>(HiveBoxName.halfNHalfCartDB);

    await Hive.openBox<IndividualFieldModel>(HiveBoxName.individualFieldDB);
    await Hive.openBox<BusinessFieldModel>(HiveBoxName.businessFieldDB);
    await Hive.openBox<IndividualFieldsModelForSelectedCustomer>(HiveBoxName.individualSelectedCustomerDB);
    await Hive.openBox<BusinessFieldModelForSelectedCustomer>(HiveBoxName.businessSelectedCustomerDB);
    await Hive.openBox<AddExtrasHiveModelForCart>(HiveBoxName.addExtrasDB);
    await Hive.openBox<OrderListHiveModel>(HiveBoxName.orderListDB);

  }
}
