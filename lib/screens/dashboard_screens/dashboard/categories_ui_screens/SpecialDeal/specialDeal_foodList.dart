import 'package:flutter/material.dart';
import 'package:metapos_mini/screens/controller/get_category_controller.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/categories_ui_screens/SpecialDeal/specialDeal_foodList_with_details.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/specialDeal_hive_model_for_cart/specialDeal_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/preference/pref_utils.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/text_widget.dart';

class SpecialDealFoodList extends StatelessWidget {
  final CategoryProvider categoryProvider;
  final int selectedSpecialDealIndex;
  final bool showSpecialDealDetails;
  final VoidCallback onSaveSuccess;
  final Function(int index, bool showDetails) onSpecialDealSelected;

  final SpecialDealHiveModelForCart? editingCartModel;
  final dynamic editingCartKey;

  const SpecialDealFoodList({
    super.key,
    required this.categoryProvider,
    required this.selectedSpecialDealIndex,
    required this.showSpecialDealDetails,
    required this.onSpecialDealSelected,
    required this.onSaveSuccess, this.editingCartModel, this.editingCartKey,
  });

  @override
  Widget build(BuildContext context) {
    final specialDealDataList = categoryProvider.specialDealDataList;

    if (specialDealDataList.isEmpty) {
      return const Center(
        child: TextWidget(
          text: "No products available",
          textColor: ColorUtils.textSecondary,
          fontSize: 14,
        ),
      );
    }

    // Guard constraint to ensure runtime safe indexing
    final safeIndex = selectedSpecialDealIndex < specialDealDataList.length
        ? selectedSpecialDealIndex
        : 0;

    final selectedDealData = specialDealDataList[safeIndex].dealData ?? [];
    final selectedDealName = specialDealDataList[safeIndex].name;
    final selectedDealId = specialDealDataList[safeIndex].id.toString();
    final selectedDealAmount = specialDealDataList[safeIndex].amount;
    final selectedDealDesc = specialDealDataList[safeIndex].desc;

    /// Show detail page instead of GridView
    if (showSpecialDealDetails) {
      return SpecialDealFoodListWithDetails(
        dealName: selectedDealName,
        dealId: selectedDealId,
        dealAmount: selectedDealAmount,
        dealData: selectedDealData,
        dealDesc: selectedDealDesc,
        cartModel: editingCartModel,
        cartKey: editingCartKey,
        onSaveSuccess: () {
          onSaveSuccess();
          },

      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Food Grid
        Expanded(
          child: GridView.builder(
            itemCount: specialDealDataList.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 0.82,
            ),
            itemBuilder: (context, index) {
              PrefUtils.setTotalSpecialDealFoodListString(specialDealDataList.length.toString());
              final item = specialDealDataList[index];

              return GestureDetector(
                onTap: () {
                  onSpecialDealSelected(index, true);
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