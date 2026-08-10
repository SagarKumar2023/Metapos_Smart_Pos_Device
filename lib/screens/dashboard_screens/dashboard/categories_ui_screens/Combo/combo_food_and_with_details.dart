import 'package:flutter/material.dart';
import 'package:metapos_mini/screens/controller/get_category_controller.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/text_widget.dart';

class ComboFoodAndWithDetails extends StatelessWidget {
  final CategoryProvider categoryProvider;
  final int selectedComboIndex;
  final Function(int index) onComboSelected;
  final Function(dynamic item)? onFoodItemTap;

  const ComboFoodAndWithDetails({
    super.key,
    required this.categoryProvider,
    required this.selectedComboIndex,
    required this.onComboSelected,
    this.onFoodItemTap,
  });

  @override
  Widget build(BuildContext context) {
    final comboDataList = categoryProvider.comboDataList;

    if (comboDataList.isEmpty) {
      return const Center(
        child: TextWidget(
          text: "No products available",
          textColor: ColorUtils.textSecondary,
          fontSize: 14,
        ),
      );
    }

    // Ensure the index doesn't overshoot if state changes elsewhere
    final safeIndex = selectedComboIndex < comboDataList.length ? selectedComboIndex : 0;
    final selectedFoodList = comboDataList[safeIndex].foodList ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Combo Categories Horizontal Slider
        SizedBox(
          height: 52,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: comboDataList.length,
            itemBuilder: (context, index) {
              final isSelected = safeIndex == index;

              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: InkWell(
                  onTap: () => onComboSelected(index),
                  borderRadius: BorderRadius.circular(100),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected ? ColorUtils.primaryLight : ColorUtils.surface,
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(
                        color: isSelected ? ColorUtils.primary : ColorUtils.border,
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Updated to match your circle check request
                        if (isSelected) ...[
                          Icon(
                            Icons.check_circle_rounded,
                            size: 16,
                            color: ColorUtils.primary,
                          ),
                          const HorizontalSpace(width: 6),
                        ],
                        TextWidget(
                          text: comboDataList[index].name ?? "",
                          fontSize: 14,
                          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                          textColor: isSelected ? ColorUtils.primaryDark : ColorUtils.grey700,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        const VerticalSpace(height: 16),

        /// Food Grid Items
        Expanded(
          child: selectedFoodList.isEmpty
              ? const Center(
            child: TextWidget(
              text: "No food items available",
              textColor: ColorUtils.textSecondary,
              fontSize: 14,
            ),
          )
              : GridView.builder(
            itemCount: selectedFoodList.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 0.82,
            ),
            itemBuilder: (context, index) {
              final item = selectedFoodList[index];
              final String title = item.name ?? "";
              final String price = "\$${item.price ?? "0.00"}";
              final String type = item.foodType?.toString() ?? "";

              return GestureDetector(
                onTap: () => onFoodItemTap?.call(item),
                child: Container(
                  decoration: BoxDecoration(
                    color: ColorUtils.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: ColorUtils.border, width: 0.5),
                  ),
                  child: Stack(
                    children: [
                      Padding(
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
                              text: title,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                              maxLine: 2,
                              textColor: ColorUtils.textPrimary,
                            ),
                            const VerticalSpace(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextWidget(
                                  text: price,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                  textColor: ColorUtils.sale,
                                ),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.circle,
                                      size: 10,
                                      color: (type.toUpperCase().contains('DRINK') ||
                                          type.toUpperCase().contains('VEG'))
                                          ? ColorUtils.success
                                          : ColorUtils.error,
                                    ),
                                    const HorizontalSpace(width: 4),
                                    TextWidget(
                                      text: type,
                                      fontSize: 10,
                                      textColor: ColorUtils.textSecondary,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      if (item.soldOut == 1)
                        Positioned(
                          top: 12,
                          left: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                            decoration: BoxDecoration(
                              color: ColorUtils.error,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const TextWidget(
                              text: "SOLD OUT",
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                              textColor: ColorUtils.surface,
                            ),
                          ),
                        ),
                    ],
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