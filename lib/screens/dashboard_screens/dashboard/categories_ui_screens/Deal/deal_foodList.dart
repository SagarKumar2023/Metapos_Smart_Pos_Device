import 'package:flutter/material.dart';
import 'package:metapos_mini/screens/controller/get_category_controller.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/categories_ui_screens/Deal/deal_foodList_with_details.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/deal_hive_model_for_cart/deal_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/text_widget.dart';

class DealFoodList extends StatelessWidget {
  final CategoryProvider categoryProvider;
  final int selectedDealIndex;
  final bool showDealDetails;
  final VoidCallback onSaveSuccess;
  final Function(int index, bool showDetails) onDealSelected;

  final DealHiveModelForCart? cartModel;
  final dynamic cartKey;

  const DealFoodList({
    super.key,
    required this.categoryProvider,
    required this.selectedDealIndex,
    required this.showDealDetails,
    required this.onDealSelected, required this.onSaveSuccess, this.cartModel, this.cartKey,
  });

  @override
  Widget build(BuildContext context) {
    final dealDataList = categoryProvider.dealDataList;
    if (dealDataList.isEmpty) {
      return const Center(
        child: TextWidget(
          text: "No products available",
          textColor: ColorUtils.textSecondary,
          fontSize: 14,
        ),
      );
    }

    // Protection to keep index safely within list range
    final safeIndex = selectedDealIndex < dealDataList.length ? selectedDealIndex : 0;

    final selectedDealData = dealDataList[safeIndex].dealData ?? [];
    final selectedDealName = dealDataList[safeIndex].name;
    final selectedDealId = dealDataList[safeIndex].id.toString();
    final selectedDealAmount = dealDataList[safeIndex].amount;
    final selectedDealDesc = dealDataList[safeIndex].desc;

    /// Show detail page instead of GridView
    if (showDealDetails) {
      return DealFoodListWithDetails(
        dealName: selectedDealName,
        dealId: selectedDealId,
        dealAmount: selectedDealAmount,
        dealData: selectedDealData,
        dealDesc: selectedDealDesc,
        onSaveSuccess: () {
          onSaveSuccess();
        },
        cartModel: cartModel,
        cartKey: cartKey,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Food Grid
        Expanded(
          child: GridView.builder(
            itemCount: dealDataList.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 0.82,
            ),
            itemBuilder: (context, index) {
              final item = dealDataList[index];

              return GestureDetector(
                onTap: () {
                  // Fire update callback upward to modify parent state cleanly
                  onDealSelected(index, true);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: ColorUtils.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: ColorUtils.border,
                      width: 0.5,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: ColorUtils.grey100,
                              borderRadius: BorderRadius.circular(12),
                              image: const DecorationImage(
                                image: AssetImage("assets/product_image/pizza.jpg"),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        const VerticalSpace(height: 10),
                        TextWidget(
                          text: item.name ?? "",
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                          maxLine: 1,
                          textColor: ColorUtils.textPrimary,
                        ),
                        const VerticalSpace(height: 5),
                        TextWidget(
                          text: item.desc ?? "",
                          fontWeight: FontWeight.w500,
                          fontSize: 11,
                          maxLine: 1,
                          textColor: ColorUtils.textSecondary,
                        ),
                        const VerticalSpace(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextWidget(
                              text: "\$${item.amount ?? "0.00"}",
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              textColor: ColorUtils.sale,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}