import 'package:flutter/material.dart';
import 'package:metapos_mini/screens/controller/get_category_controller.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/categories_ui_screens/HalfNHalf/halfNHalf_foodList_with_details.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/halfNHalf_hive_model_for_cart/halfNHalf_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/text_widget.dart';

class HalfNHalfFoodList extends StatelessWidget {
  final VoidCallback onSaveSuccess;
  final CategoryProvider categoryProvider;
  final int selectedIndex;
  final bool showDetails;
  final Function(int index, bool showDetails) onItemSelected;
  final VoidCallback? showSelectedItems;

  final HalfNHalfModelForCart? editingCartModel;
  final dynamic editingCartKey;

  const HalfNHalfFoodList({
    super.key,
    required this.categoryProvider,
    required this.selectedIndex,
    required this.showDetails,
    required this.onItemSelected, required this.onSaveSuccess, this.showSelectedItems, this.editingCartModel, this.editingCartKey,
  });

  @override
  Widget build(BuildContext context) {
    final halfNHalfDataList = categoryProvider.halfNHalfData;

    if (halfNHalfDataList.isEmpty) {
      return const Center(
        child: TextWidget(
          text: "No products available",
          textColor: ColorUtils.textSecondary,
          fontSize: 14,
        ),
      );
    }

    final safeIndex = selectedIndex < halfNHalfDataList.length ? selectedIndex : 0;
    final productName = halfNHalfDataList[safeIndex].name;
    final variant = halfNHalfDataList[safeIndex].variant ?? "";
    final foodListData = halfNHalfDataList[safeIndex].foodList;
    final productId = halfNHalfDataList[safeIndex].id.toString();
    final productDesc = halfNHalfDataList[safeIndex].desc;

    /// Show detail page instead of GridView
    if (showDetails) {
      return HalfNHalfFoodListWithDetails(
        pName: productName,
        variant: variant,
        productId: productId,
        foodListData: foodListData,
        productDesc: productDesc,
        onSaveSuccess: () {onSaveSuccess(); },
        cartModel: editingCartModel,
        cartKey: editingCartKey,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Food Grid
        Expanded(
          child: GridView.builder(
            itemCount: halfNHalfDataList.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 0.82,
            ),
            itemBuilder: (context, index) {
              final item = halfNHalfDataList[index];

              return GestureDetector(
                onTap: () {
                  onItemSelected(index, true);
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