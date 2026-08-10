import 'package:flutter/material.dart';
import 'package:metapos_mini/screens/controller/hold_customer_details_before_pay_now_controller.dart';
import 'package:metapos_mini/screens/controller/cart_all_Items_total_price_controller.dart';
import 'package:metapos_mini/screens/controller/getProductDetailsController.dart';
import 'package:metapos_mini/screens/controller/get_category_controller.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/add_customer/add_customer.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/cart_section/coupen_discount_dialog/coupen_discount_dialog.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/cart_section/discount/discountManagerCodeVerify_and_discountSection_dialog.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/cart_section/extras/add_extras_dialog.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/cart_section/extras/extras_cart_design.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/categories_ui_screens/ALL/all_cart/all_cart_design.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/categories_ui_screens/ALL/otherData_FoodList.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/categories_ui_screens/ALL/otherData_FoodList_with_details.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/categories_ui_screens/Combo/combo_food_and_with_details.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/categories_ui_screens/Deal/deal_cart/deal_cart_design.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/categories_ui_screens/Deal/deal_foodList.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/categories_ui_screens/HalfNHalf/halfNHalf_cart/halfNHalf_cart_design.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/categories_ui_screens/HalfNHalf/halfNHalf_foodList.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/categories_ui_screens/HalfNHalf/halfNHalf_price_controller.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/categories_ui_screens/SpecialDeal/specialDeal_foodList.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/categories_ui_screens/SpecialDeal/specical_deal_cart/special_deal_cart_design.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/dashboard_working_controller.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/pay_now_dialog/pay_now_dialog.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/print_alert_dialog/print_alert_dialog.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/image_utils.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/text_widget.dart';
import 'package:metapos_mini/widgets/textfield_widget.dart';
import 'package:provider/provider.dart';

class DashboardScreen extends StatefulWidget {
  final bool isCollapsed;
  const DashboardScreen({super.key, this.isCollapsed = false});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CategoryProvider>(context, listen: false).getAllCategoryData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<CategoryProvider, DashboardWorkingController>(
      builder: (context, categoryProvider, dashboardController, child) {
        if (categoryProvider.isLoading) {
          return const Center(
            child: TextWidget(text: "Loading...", textColor: ColorUtils.textSecondary, fontSize: 13),
          );
        }

        final halfNHalfPriceProvider = Provider.of<HalfNHalfPriceProvider>(context, listen: false);

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Left Panel: Catalog Section ---
            Expanded(
              flex: widget.isCollapsed ? 5 : 7,
              child: Padding(
                padding: const EdgeInsets.only(left: 0, right: 15, top: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    searchBarUi(categoryProvider, dashboardController),
                    const VerticalSpace(height: 16),
                    categoryTabsUi(halfNHalfPriceProvider, dashboardController),
                    const SizedBox(height: 16),
                    Expanded(child: _buildDynamicProductContent(categoryProvider, dashboardController)),
                  ],
                ),
              ),
            ),

            // --- Right Panel: Cart Summary Area ---
            Expanded(
              flex: widget.isCollapsed ? 3 : 4,
              child: Container(
                margin: const EdgeInsets.only(bottom: 12, top: 12),
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: ColorUtils.surface,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: ColorUtils.grey900.withOpacity(0.04),
                      blurRadius: 20,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AddCustomer(),
                    const VerticalSpace(height: 14),
                    orderTypeSelector(dashboardController),
                    const VerticalSpace(height: 20),
                    _buildCartHeader(),
                    const VerticalSpace(height: 12),
                    // added cart data list
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: ColorUtils.grey50.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: ColorUtils.grey100.withOpacity(0.5)),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
                            padding: const EdgeInsets.all(8),
                            child: Column(
                              children: [
                                ExtrasCartDesign(),
                                AllCartDesign(
                                  onOtherDataCartItemEditTap: (cartItem, key) => dashboardController.setEditingOtherData(cartItem, key),
                                  afterDelete: () => dashboardController.clearEditingOtherData(),
                                ),
                                HalfNHalfCartUi(
                                  onCartItemEditTap: (cartItem, key) => dashboardController.setEditingHalfNHalf(cartItem, key),
                                  afterDelete: () => dashboardController.clearEditingHalfNHalf(),
                                ),
                                SpecialDealCartDesign(
                                  onSpecialDealCartItemEditTap: (cartItem, key) => dashboardController.setEditingSpecialDeal(cartItem, key),
                                  afterDelete: () => dashboardController.clearEditingSpecialDeal(),
                                ),
                                DealCartDesign(
                                  onDealCartItemEditTap: (cartItem, key) {
                                    int dealIndex = categoryProvider.dealDataList.indexWhere(
                                            (deal) => deal.id.toString() == cartItem.dealId.toString()
                                    );
                                    dashboardController.setEditingDeal(cartItem, key, dealIndex);
                                  },
                                  afterDelete: () => dashboardController.clearEditingDeal(),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const VerticalSpace(height: 12),
                    _buildAnimatedBillSummary(dashboardController),
                    const VerticalSpace(height: 10),
                    _buildCheckoutActionRow(dashboardController),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ==========================================
  // Left Panel Sub-Component Extractions
  // ==========================================

  Widget searchBarUi(CategoryProvider provider, DashboardWorkingController dashboardController) {
    return Row(
      children: [
        iconButtonUi(Icons.menu, () {}),
        const HorizontalSpace(width: 12),
        Expanded(
          child: SizedBox(
            height: 44,
            child: TextFieldWidget(
              controller: dashboardController.searchController,
              borderRadius: 8,
              hintText: 'Search Product here...',
              hintTextColor: Colors.grey.withOpacity(0.7),
              enableBorderColor: Colors.grey.withOpacity(0.2),
              focusBorderColor: const Color(0xFF10B981),
              fillColor: Colors.white,
              preFixIcon: const Icon(Icons.search, color: Colors.grey, size: 20),
            ),
          ),
        ),
        const HorizontalSpace(width: 12),
        iconButtonUi(Icons.sync, () => provider.getAllCategoryData()),
      ],
    );
  }

  Widget iconButtonUi(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.withOpacity(0.2)),
        ),
        child: Icon(icon, color: Colors.black87, size: 22),
      ),
    );
  }

  Widget categoryTabsUi(HalfNHalfPriceProvider halfNHalfProvider, DashboardWorkingController dashboardController) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: dashboardController.categories.map((category) {
          final isSelected = dashboardController.selectedCategory == category;
          return Consumer<GetProductDetailsProvider>(
            builder: (context, ctr, child) {
              return GestureDetector(
                onTap: () => dashboardController.handleCategorySelection(category, ctr, halfNHalfProvider),
                child: Container(
                  margin: const EdgeInsets.only(right: 13),
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
                  decoration: BoxDecoration(
                    color: isSelected ? ColorUtils.secondaryLight : ColorUtils.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: isSelected ? ColorUtils.secondary : Colors.transparent),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.ac_unit, color: ColorUtils.secondary, size: 24),
                      const VerticalSpace(height: 8),
                      TextWidget(text: category, fontWeight: FontWeight.bold, fontSize: 13, textColor: ColorUtils.textPrimary),
                      TextWidget(text: dashboardController.getCategoryCount(category), fontSize: 10, textColor: ColorUtils.textSecondary),
                    ],
                  ),
                ),
              );
            },
          );
        }).toList(),
      ),
    );
  }

  Widget _buildDynamicProductContent(CategoryProvider categoryProvider, DashboardWorkingController dashboardController) {

    switch (dashboardController.selectedCategory) {
      case "ALL":
        return (dashboardController.selectedFoodItem != null || dashboardController.showOtherDataDetails)
            ? OtherDataFoodListWithDetails(
          key: ValueKey(dashboardController.editingOtherDataCartKey ?? dashboardController.selectedFoodItem?.id ?? "ADD_MODE"),
          mainFoodItem: dashboardController.selectedFoodItem,
          editingCartModel: dashboardController.editingOtherDataCartModel,
          editingCartKey: dashboardController.editingOtherDataCartKey,
          onSaveSuccess: () => dashboardController.clearEditingOtherData(),
        )
            : OtherDataFoodList(
          categoryProvider: categoryProvider,
          searchController: dashboardController.searchController,
          selectedCategoryIndex: dashboardController.selectedCategoryIndex,
          currentScrollHeading: dashboardController.currentScrollHeading,
          onFoodItemTap: (item) => dashboardController.selectFoodItem(item),
          onScrollManualTapChanged: (val) => dashboardController.selectedCategoryManualTap = val,
        );
      case "Combo":
        return ComboFoodAndWithDetails(
          categoryProvider: categoryProvider,
          selectedComboIndex: dashboardController.selectedComboIndex,
          onComboSelected: (idx) => dashboardController.updateComboIndex(idx),
          onFoodItemTap: (item) {},
        );
      case "Deal":
        return DealFoodList(
          key: ValueKey(dashboardController.editingDealCartKey ?? "DEAL_ADD_MODE_${dashboardController.selectedDealIndex}"),
          categoryProvider: categoryProvider,
          selectedDealIndex: dashboardController.selectedDealIndex,
          showDealDetails: dashboardController.showDealDetails,
          cartModel: dashboardController.editingDealCartModel,
          cartKey: dashboardController.editingDealCartKey,
          onDealSelected: (idx, show) => dashboardController.updateDealSelection(idx, show),
          onSaveSuccess: () => dashboardController.clearEditingDeal(),
        );
      case "Special":
        return SpecialDealFoodList(
          key: ValueKey(dashboardController.editingSpecialDealCartKey ?? "SPECIAL_DEAL_ADD_MODE_${dashboardController.selectedSpecialDealIndex}"),
          categoryProvider: categoryProvider,
          selectedSpecialDealIndex: dashboardController.selectedSpecialDealIndex,
          showSpecialDealDetails: dashboardController.showSpecialDealDetails,
          editingCartModel: dashboardController.editingSpecialDealCartModel,
          editingCartKey: dashboardController.editingSpecialDealCartKey,
          onSpecialDealSelected: (idx, show) => dashboardController.updateSpecialDealSelection(idx, show),
          onSaveSuccess: () => dashboardController.clearEditingSpecialDeal(),
        );
      case "Half/Half":
        return HalfNHalfFoodList(
          key: ValueKey(dashboardController.editingHalfNHalfCartKey ?? "HalfNHalf_ADD_MODE_${dashboardController.selectedHalfNHalfIndex}"),
          categoryProvider: categoryProvider,
          selectedIndex: dashboardController.selectedHalfNHalfIndex,
          showDetails: dashboardController.showSpecialDealDetails,
          editingCartModel: dashboardController.editingHalfNHalfCartModel,
          editingCartKey: dashboardController.editingHalfNHalfCartKey,
          onItemSelected: (idx, show) => dashboardController.updateHalfNHalfSelection(idx, show),
          onSaveSuccess: () => dashboardController.clearEditingHalfNHalf(),
        );
      default:
        return const SizedBox.shrink();
    }
  }

  // ==========================================
  // Right Panel Sub-Component Extractions
  // ==========================================

  Widget orderTypeSelector(DashboardWorkingController dashboardController) {
    final options = [
      'Dine in', 'Take Away', 'Doordash', 'Delivery', 'Menulog', 'Deliveroo',
      'Loke', 'Liven', 'Kbox', 'Groiupon', 'Payo', 'Universal', 'Eat Club',
      'Millenial', 'Walk In', 'Wine Bar', 'Phone Order', 'Hey You', 'pickup'
    ];

    return Container(
      height: 48,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: ColorUtils.grey100.withOpacity(0.8),
        borderRadius: BorderRadius.circular(16),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double itemWidth = (constraints.maxWidth - 10) / 3;
          final int selectedIndex = options.indexOf(dashboardController.selectedOrderType);

          return Stack(
            children: [
              if (selectedIndex != -1)
                ValueListenableBuilder<double>(
                  valueListenable: dashboardController.scrollOffsetNotifier,
                  builder: (context, currentScrollOffset, __) {
                    return TweenAnimationBuilder<double>(
                      duration: const Duration(milliseconds: 350),
                      curve: Curves.fastOutSlowIn,
                      tween: Tween<double>(end: selectedIndex * (itemWidth + 4)),
                      builder: (context, animatedBasePosition, child) {
                        return Positioned(
                          left: animatedBasePosition - currentScrollOffset + 2,
                          top: 0,
                          width: itemWidth,
                          height: 38,
                          child: child!,
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: ColorUtils.surface,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: ColorUtils.primary.withOpacity(0.12),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),

              ListView.builder(
                controller: dashboardController.orderTypeScrollController,
                scrollDirection: Axis.horizontal,
                itemCount: options.length,
                physics: const BouncingScrollPhysics(),
                itemBuilder: (context, index) {
                  final opt = options[index];
                  final isSelected = dashboardController.selectedOrderType == opt;

                  return GestureDetector(
                    onTap: () {
                      dashboardController.setOrderType(opt, itemWidth);
                      Provider.of<HoldCustomerDetailsBeforePayNowController>(context, listen: false)
                          .setOrderType(opt);

                      double targetOffset = (index * (itemWidth + 4)) - itemWidth;
                      if (targetOffset < 0) targetOffset = 0;

                      final maxScroll = dashboardController.orderTypeScrollController.position.maxScrollExtent;
                      if (targetOffset > maxScroll) targetOffset = maxScroll;

                      dashboardController.orderTypeScrollController.animateTo(
                        targetOffset,
                        duration: const Duration(milliseconds: 350),
                        curve: Curves.easeInOutCubic,
                      );
                    },
                    child: Container(
                      width: itemWidth,
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      color: Colors.transparent,
                      alignment: Alignment.center,
                      child: AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 200),
                        style: TextStyle(
                          fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                          fontSize: 12,
                          letterSpacing: isSelected ? 0.2 : 0,
                          color: isSelected ? ColorUtils.primary : ColorUtils.textSecondary,
                        ),
                        child: Text(
                          opt,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
  Widget _buildCartHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextWidget(text: "Current Cart", fontWeight: FontWeight.w800, fontSize: 18, textColor: ColorUtils.textPrimary),
            TextWidget(text: "Review your selection below", fontSize: 11, textColor: ColorUtils.textSecondary),
          ],
        ),
        Consumer<CartAllItemsTotalPriceController>(
          builder: (context, cartTotalController, child) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [ColorUtils.primary, ColorUtils.primary.withOpacity(0.8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: ColorUtils.primary.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Row(
                children: [
                  const Icon(Icons.shopping_cart_outlined, color: Colors.white, size: 14),
                  const HorizontalSpace(width: 6),
                  TextWidget(
                    text: "${cartTotalController.totalItemsCount} Items",
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    textColor: Colors.white,
                  ),
                ],
              ),
            );
          },
        )
      ],
    );
  }

  Widget _buildAnimatedBillSummary(DashboardWorkingController dashboardController) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      child: dashboardController.billCalculationSummaryVisible
          ? Column(
        children: [
          _buildBillCalculationSummaryCard(),
          const VerticalSpace(height: 14),
        ],
      )
          : const SizedBox.shrink(),
    );
  }

  Widget _buildBillCalculationSummaryCard() {
    return Consumer<CartAllItemsTotalPriceController>(
      builder: (context, finalController, child) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          Provider.of<HoldCustomerDetailsBeforePayNowController>(context, listen: false).setBillDetails(
            subtotal: finalController.subtotalPrice,
            discountAmount: finalController.customDiscountAmount,
            discountLabel: finalController.discountValue > 0
                ? (finalController.isPercentage
                    ? "${finalController.discountValue.toStringAsFixed(2)}%"
                    : "\$${finalController.discountValue.toStringAsFixed(2)}")
                : '',
            couponAmount: finalController.couponDiscountAmount,
            couponCode: finalController.appliedCouponCode,
            tax: 0.0,
            gst: 0.0,
            posSurcharge: finalController.posCharge,
            totalPayable: finalController.payableAmount,
          );
        });

        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: ColorUtils.grey50,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: ColorUtils.border),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  SummaryActionButton(
                      icon:Icons.discount_outlined,
                      text: 'Discount',
                      onTap: (){
                        showDiscountWorkflow(context);
                      }
                  ),
                  const HorizontalSpace(width: 6),
                  SummaryActionButton(
                      icon:Icons.local_offer_outlined,
                      text:  'Coupon',
                      onTap: (){
                        showAddCouponDialog(context, 12.00);
                      }
                  ),
                  const HorizontalSpace(width: 6),
                  SummaryActionButton(
                      icon:Icons.add_circle_outline_rounded,
                      text:  'Extras',
                      onTap: (){
                        showAddExtrasDialog(context);
                      }
                  ),
                ],
              ),
              const VerticalSpace(height: 14),
              _buildBillRow("Subtotal", "\$${finalController.subtotalPrice.toStringAsFixed(2)}", isTotal: false),
              const VerticalSpace(height: 3),
              if (finalController.discountValue > 0)
                InkWell(
                  onTap: (){
                    finalController.clearDiscount();

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Custom discount removed')),
                    );
                  },
                  child: _buildBillRow(
                      "Custom Discount(${finalController.isPercentage ? "${finalController.discountValue.toStringAsFixed(2)}%" : "\$${finalController.discountValue.toStringAsFixed(2)}" })",
                      "-\$${finalController.customDiscountAmount.toStringAsFixed(2)}",
                      isTotal: false,
                      isDiscount: true),
                ),
              if (finalController.couponValue > 0)
                InkWell(
                  onTap: (){
                    finalController.clearCoupon();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Coupon removed successfully')),
                    );                    },
                  child: _buildBillRow(
                      "Coupon Discount(${finalController.appliedCouponCode})",
                      "-\$${finalController.couponDiscountAmount.toStringAsFixed(2)}",
                      isTotal: false,
                      isDiscount: true),
                ),
              const VerticalSpace(height: 3),
              _buildBillRow("Tax", "\$0.00", isTotal: false),
              const VerticalSpace(height: 3),
              _buildBillRow("GST", "\$0.00", isTotal: false),
              const VerticalSpace(height: 3),
              _buildBillRow("Pos Surcharge(10.0%)", "+\$${finalController.posCharge.toStringAsFixed(2)}", isTotal: false),
              const VerticalSpace(height: 6),
              Divider(color: ColorUtils.divider, thickness: 1),
              const VerticalSpace(height: 6),
              _buildBillRow("Total Payable", "\$${finalController.payableAmount.toStringAsFixed(2)}", isTotal: true),
            ],
          ),
        );
      },
    );
  }



  Widget _buildBillRow(String label, String amount, {required bool isTotal, bool isDiscount = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TextWidget(
          text: label,
          fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
          fontSize: isTotal ? 14 : 12,
          textColor: isTotal ? ColorUtils.textPrimary : ColorUtils.textSecondary,
        ),
        TextWidget(
          text: amount,
          fontWeight: FontWeight.bold,
          fontSize: isTotal ? 16 : 13,
          textColor: isTotal ? ColorUtils.sale : (isDiscount ? ColorUtils.error : ColorUtils.textPrimary),
        ),
      ],
    );
  }

  Widget _buildCheckoutActionRow(DashboardWorkingController dashboardController) {
    return Row(
      children: [
        InkWell(
          onTap: () => dashboardController.toggleBillSummary(),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              color: ColorUtils.grey100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: ColorUtils.border),
            ),
            alignment: Alignment.center,
            child: Image(
              image: AssetImage(dashboardController.billCalculationSummaryVisible ? ImageUtils.ArrowBottom : ImageUtils.ArrowTop),
              height: 20,
              width: 20,
              color: ColorUtils.textPrimary,
            ),
          ),
        ),
        const HorizontalSpace(width: 8),
        Expanded(
          flex: 3,
          child: InkWell(
            onTap: () {
              showPrintAlertDialog(
                context,
                onPrint: () {
                  // TODO: Place your actual print logic code execution here!
                  print("Printing processing...");
                },
              );
              // create exact image design dialog ,open after click
            },
            borderRadius: BorderRadius.circular(12),
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: ColorUtils.error.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ColorUtils.error.withOpacity(0.15)),
              ),
              alignment: Alignment.center,
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.print_rounded, size: 18, color: ColorUtils.refund),
                  HorizontalSpace(width: 6),
                  TextWidget(text: 'Print', fontWeight: FontWeight.bold, fontSize: 13, textColor: ColorUtils.refund),
                ],
              ),
            ),
          ),
        ),
        const HorizontalSpace(width: 8),
        Expanded(
          flex: 6,
          child: InkWell(
            onTap: () {
              showDialog(
                context: context,
                barrierDismissible: true,
                builder: (context) => const Dialog(
                  backgroundColor: Colors.transparent,
                  insetPadding: EdgeInsets.symmetric(horizontal: 40, vertical: 24),
                  child: PayNowDialog(),
                ),
              );
            },
            borderRadius: BorderRadius.circular(12),
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: ColorUtils.sale,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: ColorUtils.sale.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 4))],
              ),
              alignment: Alignment.center,
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.check_circle_outline_rounded, size: 18, color: ColorUtils.surface),
                  HorizontalSpace(width: 6),
                  TextWidget(text: 'Pay Now', fontWeight: FontWeight.bold, fontSize: 13, textColor: ColorUtils.surface),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}


class SummaryActionButton extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onTap;

  const SummaryActionButton({
    super.key,
    required this.icon,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: EdgeInsets.only(left: 10,right: 10),
        height: 36,
        decoration: BoxDecoration(
          color: ColorUtils.secondaryLight,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: ColorUtils.secondary.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 14, color: ColorUtils.secondary),
            const HorizontalSpace(width: 4),
            TextWidget(
              text: text,
              fontWeight: FontWeight.bold,
              fontSize: 11,
              textColor: ColorUtils.secondary,
            ),
          ],
        ),
      ),
    );
  }
}
