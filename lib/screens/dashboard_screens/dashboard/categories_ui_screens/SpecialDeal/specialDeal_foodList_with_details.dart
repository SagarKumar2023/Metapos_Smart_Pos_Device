import 'package:flutter/material.dart';
import 'package:metapos_mini/models/CategoryModel.dart';
import 'package:metapos_mini/utils/Hive_utils/HiveBoxes.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/specialDeal_hive_model_for_cart/specialDeal_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/text_widget.dart';

class SpecialDealFoodListWithDetails extends StatefulWidget {
  final String dealName;
  final String dealAmount;
  final List<DealData> dealData;
  final String dealId;
  final String dealDesc;
  final VoidCallback onSaveSuccess;

  final SpecialDealHiveModelForCart? cartModel;
  final dynamic cartKey;

  const SpecialDealFoodListWithDetails({
    super.key,
    required this.dealName,
    required this.dealAmount,
    required this.dealData,
    required this.dealId,
    required this.dealDesc, required this.onSaveSuccess, this.cartModel, this.cartKey,
  });

  @override
  State<SpecialDealFoodListWithDetails> createState() => _SpecialDealFoodListWithDetailsState();
}

class _SpecialDealFoodListWithDetailsState extends State<SpecialDealFoodListWithDetails> {
  List<String?> selectedItems = [];

  @override
  void initState() {
    super.initState();
    // Check if we are running in edit-mode or adding fresh items
    if (widget.cartModel != null) {
      selectedItems = List<String?>.from(widget.cartModel!.selectedDealFood);
    } else {
      selectedItems = List<String?>.filled(widget.dealData.length, null);
    }
  }

  @override
  void didUpdateWidget(covariant SpecialDealFoodListWithDetails oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.cartKey != oldWidget.cartKey) {
      setState(() {
        if (widget.cartModel != null) {
          selectedItems = List<String?>.from(widget.cartModel!.selectedDealFood);
        } else {
          selectedItems = List<String?>.filled(widget.dealData.length, null);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      decoration: BoxDecoration(
        color: ColorUtils.surface,
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(24),
          topLeft: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: ColorUtils.textPrimary.withOpacity(0.06),
            blurRadius: 32,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(24),
          topLeft: Radius.circular(24),
        ),
        child: Stack(
          children: [
            // Scrollable Content Area
            SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildDealBannerPanel(),
                  _buildDealCustomizationPanel(),
                  const VerticalSpace(height: 90),
                ],
              ),
            ),

            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.fromLTRB(18.0, 16.0, 18.0, 24.0),
                color: ColorUtils.surface,
                child: SizedBox(
                  width: double.infinity,
                  height: 58,
                  child: ElevatedButton(
                    onPressed: () {
                      final box = HiveBoxes.specialDealCartDB();
                      final List<String> dealsCategory = widget.dealData.map((e) => e.category).toList();
                      final List<String> dealsNumberOfItem = widget.dealData.map((e) => e.numberOfItem).toList();
                      final List<String> variantName = widget.dealData.map((e) => e.variantName).toList();

                      final model = SpecialDealHiveModelForCart(
                        dealId: int.parse(widget.dealId.toString()),
                        dealName: widget.dealName,
                        dealDesc: widget.dealDesc,
                        dealPrice: widget.dealAmount,
                        dealType: dealsCategory,
                        selectedDealFood: selectedItems,
                        dealNumberOfItem: dealsNumberOfItem,
                        variantName: variantName,
                        addAndEditItemCount: widget.cartModel?.addAndEditItemCount ?? "1",
                        addAndEditNote: widget.cartModel?.addAndEditNote,
                      );

                      if (widget.cartKey != null) {
                        // UPDATE EXISTING CART ENTRY IN HIVE
                        box.put(widget.cartKey, model);
                        widget.onSaveSuccess();
                      } else {
                        // ADD FRESH NEW ENTRY INTO CART HIVE BOX
                        box.add(model);
                        widget.onSaveSuccess();
                      }

                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorUtils.primaryDark,
                      foregroundColor: ColorUtils.surface,
                      elevation: 0,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children:  [
                        TextWidget(
                          text: widget.cartKey != null
                              ? 'Update Cart \$${widget.dealAmount}'
                              : 'Add to cart \$${widget.dealAmount}',
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          textColor: ColorUtils.surface,
                          letterSpacing: -0.2,
                        ),
                        const HorizontalSpace(width: 8),
                        const Icon(Icons.shopping_bag_outlined, size: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // Premium Banner Panel with Text/Price Overlay
  // ==========================================
  Widget _buildDealBannerPanel() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18.0, 18.0, 18.0, 0.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Stack(
              children: [
                Image.asset(
                  'assets/images/pizza_view.jpg',
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: 200,
                  errorBuilder: (context, error, stackTrace) {
                    return Image.network(
                      'https://images.pexels.com/photos/1146760/pexels-photo-1146760.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2',
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: 200,
                    );
                  },
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.1),
                          Colors.black.withOpacity(0.75),
                        ],
                        stops: const [0.0, 0.4, 1.0],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 24,
                  right: 24,
                  bottom: 24,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextWidget(
                              text: widget.dealName,
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              textColor: ColorUtils.surface,
                              letterSpacing: -0.5,
                            ),
                            const VerticalSpace(height: 6),
                            TextWidget(
                              text: widget.dealDesc.isNotEmpty ? widget.dealDesc : 'Delicious combo variant configured explicitly for your choice.',
                              textColor: ColorUtils.grey300,
                              fontSize: 13,
                              height: 1.3,
                              maxLine: 2,
                            ),
                          ],
                        ),
                      ),
                      const HorizontalSpace(width: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                        decoration: BoxDecoration(
                          color: ColorUtils.surface.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: ColorUtils.surface.withOpacity(0.25),
                            width: 1.5,
                          ),
                        ),
                        child: TextWidget(
                          text: '\$${widget.dealAmount}',
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          textColor: ColorUtils.surface,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // Deal Items Customization Panel
  // ==========================================
  Widget _buildDealCustomizationPanel() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18.0, 24.0, 18.0, 0.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: widget.dealData.length,
            itemBuilder: (context, index) {
              final data = widget.dealData[index];
              final List<FoodList> foodList = data.foodList;

              return Padding(
                padding: EdgeInsets.only(bottom: index == widget.dealData.length - 1 ? 0 : 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextWidget(
                      text: '${data.numberOfItem}X ${data.variantName} "${data.category}"',
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      textColor: ColorUtils.grey700,
                    ),
                    const VerticalSpace(height: 12),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: foodList.map((food) {
                        bool isSelected = selectedItems[index] == food.name;

                        return InkWell(
                          onTap: () {
                            setState(() {
                              selectedItems[index] = food.name;
                            });
                          },
                          borderRadius: BorderRadius.circular(100),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 150),
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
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
                                Icon(
                                  isSelected ? Icons.radio_button_checked_rounded : Icons.radio_button_off_rounded,
                                  size: 18,
                                  color: isSelected ? ColorUtils.primary : ColorUtils.grey400,
                                ),
                                const HorizontalSpace(width: 8),
                                TextWidget(
                                  text: food.name,
                                  fontSize: 14,
                                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                                  textColor: isSelected ? ColorUtils.primaryDark : ColorUtils.grey700,
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}