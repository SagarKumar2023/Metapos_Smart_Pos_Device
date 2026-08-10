import 'package:flutter/material.dart';
import 'package:metapos_mini/screens/controller/get_category_controller.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/preference/pref_utils.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/text_widget.dart';

class OtherDataFoodList extends StatelessWidget {
  final CategoryProvider categoryProvider;
  final TextEditingController searchController;
  final int selectedCategoryIndex;
  final ValueNotifier<String> currentScrollHeading;
  final Function(dynamic item) onFoodItemTap;
  final Function(bool value)? onScrollManualTapChanged;

  const OtherDataFoodList({
    super.key,
    required this.categoryProvider,
    required this.searchController,
    required this.selectedCategoryIndex,
    required this.currentScrollHeading,
    required this.onFoodItemTap,
    this.onScrollManualTapChanged,
  });

  @override
  Widget build(BuildContext context) {
    final otherDataList = categoryProvider.otherDataList;

    if (otherDataList.isEmpty) {
      return const Center(
        child: TextWidget(
          text: "No products available",
          textColor: ColorUtils.textSecondary,
          fontSize: 14,
        ),
      );
    }

    List<dynamic> foodItems = [];
    List<dynamic> parentCategoriesOfItems = [];
    String currentHeadingName = "ALL ITEMS";
    final String searchQuery = searchController.text.trim().toLowerCase();
    final bool isSearching = searchQuery.isNotEmpty;

    if (isSearching) {
      currentHeadingName = "SEARCH RESULTS";
      for (var category in otherDataList) {
        final items = category.foodList ?? [];
        for (var item in items) {
          final String itemName = (item.name ?? '').toLowerCase();
          if (itemName.contains(searchQuery)) {
            foodItems.add(item);
            parentCategoriesOfItems.add(category);
          }
        }
      }
    } else {
      if (selectedCategoryIndex == 0) {
        currentHeadingName = "ALL ITEMS";
        for (var category in otherDataList) {
          final items = category.foodList ?? [];
          for (var item in items) {
            foodItems.add(item);
            parentCategoriesOfItems.add(category);
          }
        }
      } else {
        final targetIndex = selectedCategoryIndex - 1;
        if (targetIndex < otherDataList.length) {
          final selectedCategory = otherDataList[targetIndex];
          currentHeadingName = (selectedCategory.name ?? 'Unknown').toUpperCase();

          final items = selectedCategory.foodList ?? [];
          for (var item in items) {
            foodItems.add(item);
            parentCategoriesOfItems.add(selectedCategory);
          }
        }
      }
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (isSearching) {
        currentScrollHeading.value = "SEARCH RESULTS";
      } else if (selectedCategoryIndex != 0) {
        currentScrollHeading.value = currentHeadingName;
      } else if (parentCategoriesOfItems.isNotEmpty && currentScrollHeading.value == "ALL ITEMS") {
        currentScrollHeading.value = (parentCategoriesOfItems[0].name ?? 'ALL ITEMS').toUpperCase();
      }
    });

    if (foodItems.isEmpty) {
      return const Center(
        child: TextWidget(
          text: "No items found matching your search",
          textColor: ColorUtils.textSecondary,
          fontSize: 14,
        ),
      );
    }

    return NotificationListener<ScrollNotification>(
      onNotification: (ScrollNotification scrollInfo) {
        if (isSearching) return true;

        if (selectedCategoryIndex == 0 && scrollInfo is ScrollUpdateNotification) {
          final scrollOffset = scrollInfo.metrics.pixels;

          const int crossAxisCount = 3;
          const double crossAxisSpacing = 14.0;
          const double mainAxisSpacing = 14.0;

          final screenWidth = MediaQuery.of(context).size.width;
          final gridWidth = screenWidth - 32;
          final itemWidth = (gridWidth - (crossAxisSpacing * (crossAxisCount - 1))) / crossAxisCount;
          final itemHeight = itemWidth / 0.82;
          final rowHeight = itemHeight + mainAxisSpacing;

          int visibleRowIndex = (scrollOffset / rowHeight).floor();
          if (visibleRowIndex < 0) visibleRowIndex = 0;

          int firstVisibleItemIndex = visibleRowIndex * crossAxisCount;

          if (firstVisibleItemIndex < parentCategoriesOfItems.length) {
            final currentVisibleCategory = parentCategoriesOfItems[firstVisibleItemIndex];
            final categoryName = (currentVisibleCategory.name ?? 'Unknown').toUpperCase();

            if (currentScrollHeading.value != categoryName) {
              currentScrollHeading.value = categoryName;
            }
          }
        }

        if (scrollInfo is ScrollEndNotification) {
          onScrollManualTapChanged?.call(false);
        }
        return true;
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0),
            child: ValueListenableBuilder<String>(
              valueListenable: currentScrollHeading,
              builder: (context, headingName, child) {
                return TextWidget(
                  text: headingName,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  textColor: ColorUtils.textPrimary,
                );
              },
            ),
          ),

          Expanded(
            child: GridView.builder(
              itemCount: foodItems.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 0.82,
              ),
              itemBuilder: (context, index) {
                final item = foodItems[index];
                final associatedCategory = parentCategoriesOfItems[index];
                final String title = item.name ?? 'No Title';
                final String foodId = item.id?.toString() ?? 'No Food Id';
                final String price = '\$${item.price ?? '0.00'}';
                final String type = (associatedCategory.type ?? 'Veg').toUpperCase();

                return GestureDetector(
                  onTap: () {
                    // Triggers state adjustments beautifully in parent
                    onFoodItemTap(item);
                    PrefUtils.setFoodId(foodId);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: ColorUtils.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: ColorUtils.border, width: 0.5),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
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
                                    color: (type.contains('DRINK') || type.contains('VEG'))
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
                              )
                            ],
                          ),
                          const VerticalSpace(height: 10),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}