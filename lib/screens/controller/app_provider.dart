import 'package:metapos_mini/screens/controller/cart_all_Items_total_price_controller.dart';
import 'package:metapos_mini/screens/controller/deal_price_controller.dart';
import 'package:metapos_mini/screens/controller/extras_price_controller.dart';
import 'package:metapos_mini/screens/controller/getProductDetailsController.dart';
import 'package:metapos_mini/screens/controller/get_category_controller.dart';
import 'package:metapos_mini/screens/controller/halfNHalf_price__cart_controller.dart';
import 'package:metapos_mini/screens/controller/other_data_price_controller.dart';
import 'package:metapos_mini/screens/controller/special_deal_price_controller.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/categories_ui_screens/HalfNHalf/halfNHalf_price_controller.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/dashboard_working_controller.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/pay_now_dialog/pay_now_dialog_controller.dart';
import 'package:metapos_mini/screens/controller/hold_customer_details_before_pay_now_controller.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

class AppProviders {
  /// Centralized list containing all application global providers
  static List<SingleChildWidget> get providers => [
    ChangeNotifierProvider(create: (_) => CategoryProvider()),
    ChangeNotifierProvider(create: (_) => GetProductDetailsProvider()),
    ChangeNotifierProvider(create: (_) => HalfNHalfPriceProvider()),
    ChangeNotifierProvider(create: (_) => HalfNHalfPriceCartController()),
    ChangeNotifierProvider(create: (_) => DealsPriceCartController()),
    ChangeNotifierProvider(create: (_) => OtherDataPriceCartController()),
    ChangeNotifierProvider(create: (_) => SpecialDealsPriceCartController()),
    ChangeNotifierProvider(create: (_) => PayNowDialogController()),
    ChangeNotifierProvider(create: (_) => DashboardWorkingController()),
    ChangeNotifierProvider(create: (_) => ExtrasPriceCartController()),
    ChangeNotifierProvider(create: (_) => HoldCustomerDetailsBeforePayNowController()),


    ChangeNotifierProxyProvider5<
        OtherDataPriceCartController,
        DealsPriceCartController,
        SpecialDealsPriceCartController,
        HalfNHalfPriceCartController,
        ExtrasPriceCartController,
        CartAllItemsTotalPriceController>(
      create: (context) => CartAllItemsTotalPriceController(
        bouquetsController: Provider.of<OtherDataPriceCartController>(context, listen: false),
        dealsController: Provider.of<DealsPriceCartController>(context, listen: false),
        specialDealsController: Provider.of<SpecialDealsPriceCartController>(context, listen: false),
        halfNHalfController: Provider.of<HalfNHalfPriceCartController>(context, listen: false),
        extrasController: Provider.of<ExtrasPriceCartController>(context, listen: false),
      ),
      update: (context, bouquets, deals, specialDeals, halfNHalf, extras, previous) {
        final instance = CartAllItemsTotalPriceController(
          bouquetsController: bouquets,
          dealsController: deals,
          specialDealsController: specialDeals,
          halfNHalfController: halfNHalf,
          extrasController: extras,
        );
        if (previous != null) {
          // 1. Existing Custom Discount state persist karien
          instance.setDiscount(previous.discountValue, previous.isPercentage);

          // 2. 🔥 FIX: Coupon state ko bhi purane instance se naye instance me transfer karien
          if (previous.couponValue > 0) {
            instance.setCoupon(
              previous.appliedCouponCode,
              previous.couponValue,
              previous.isCouponPercentage,
            );
          }
        }
        return instance;
        // if (previous != null) {
        //   instance.setDiscount(previous.discountValue, previous.isPercentage);
        // }
        // return instance;
      },
    ),
  ];
}