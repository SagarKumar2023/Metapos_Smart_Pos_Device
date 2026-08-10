import 'package:flutter/material.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/categories_ui_screens/HalfNHalf/halfNHalf_price_controller.dart';
import 'package:metapos_mini/utils/Hive_utils/HiveBoxes.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/halfNHalf_hive_model_for_cart/halfNHalf_hive_model_for_cart.dart';
import 'package:provider/provider.dart';
import 'package:metapos_mini/models/CategoryModel.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/text_widget.dart';

class HalfNHalfFoodListWithDetails extends StatefulWidget {
  final String pName;
  final List<FoodList> foodListData;
  final String variant;
  final String productId;
  final String productDesc;
  final VoidCallback onSaveSuccess;

  // ADD THESE TWO FIELDS FOR EDIT MODE
  final HalfNHalfModelForCart? cartModel;
  final dynamic cartKey;

  const HalfNHalfFoodListWithDetails({
    super.key,
    required this.pName,
    required this.variant,
    required this.foodListData,
    required this.productId,
    required this.productDesc,
    required this.onSaveSuccess,
    this.cartModel, // Optional edit data
    this.cartKey,   // Hive item key
  });

  @override
  State<HalfNHalfFoodListWithDetails> createState() => _HalfNHalfFoodListWithDetailsState();
}

class _HalfNHalfFoodListWithDetailsState extends State<HalfNHalfFoodListWithDetails> {
  List<String> firstHalfSelectedAddons = [];
  List<String> secondHalfSelectedAddons = [];

  String? firstHalfSelect;
  String? firstHalfSelectedName;
  String? firstHalfSelectedVariant;
  String? firstHalfSelectedPrice;

  String? secondHalfSelect;
  String? secondHalfSelectedName;
  String? secondHalfSelectedVariant;
  String? secondHalfSelectedPrice;

  final Set<String> firstHalfSelectedRemoveItems = {};
  final Set<String> secondHalfSelectedRemoveItems = {};


  @override
  void initState() {
    super.initState();

    // If we are editing an item, pre-fill all variables from the cart model
    if (widget.cartModel != null) {
      final model = widget.cartModel!;
      firstHalfSelectedAddons = List.from(model.firstHalfSelectedAddons ?? []);
      secondHalfSelectedAddons = List.from(model.secondHalfSelectedAddons ?? []);

      firstHalfSelect = model.firstHalfSelect;
      firstHalfSelectedName = model.firstHalfSelectedName;
      firstHalfSelectedVariant = model.firstHalfSelectedVariant;
      firstHalfSelectedPrice = model.firstHalfSelectedPrice;

      secondHalfSelect = model.secondHalfSelect;
      secondHalfSelectedName = model.secondHalfSelectedName;
      secondHalfSelectedVariant = model.secondHalfSelectedVariant;
      secondHalfSelectedPrice = model.secondHalfSelectedPrice;

      firstHalfSelectedRemoveItems.clear();
      firstHalfSelectedRemoveItems.addAll(model.firstHalfSelectedRemoveItems ?? []);

      secondHalfSelectedRemoveItems.clear();
      secondHalfSelectedRemoveItems.addAll(model.secondHalfSelectedRemoveItems ?? []);

      // Sync the pricing provider with the saved base prices and addons
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final priceProvider = Provider.of<HalfNHalfPriceProvider>(context, listen: false);
        priceProvider.clearAll();

        if (firstHalfSelectedPrice != null) {
          priceProvider.setFirstHalfBasePrice(double.parse(firstHalfSelectedPrice!));
        }
        if (secondHalfSelectedPrice != null) {
          priceProvider.setSecondHalfBasePrice(double.parse(secondHalfSelectedPrice!));
        }

        // Recalculate addon prices into the price provider safely
        final processedFirstAddons = <String>{};
        final processedSecondAddons = <String>{};
        for (var foodItem in widget.foodListData) {
          for (var addOn in foodItem.addonsDataArray) {
            final addonName = addOn.addonsName.toString();
            final addonPrice = double.parse(addOn.addonsPrice.toString());

            if (firstHalfSelectedAddons.contains(addonName) && !processedFirstAddons.contains(addonName)) {
              priceProvider.addFirstHalfAddon(addonPrice);
              processedFirstAddons.add(addonName);
            }
            if (secondHalfSelectedAddons.contains(addonName) && !processedSecondAddons.contains(addonName)) {
              priceProvider.addSecondHalfAddon(addonPrice);
              processedSecondAddons.add(addonName);
            }
          }
        }
      });
    }
  }

  @override
  void didUpdateWidget(covariant HalfNHalfFoodListWithDetails oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.cartKey != oldWidget.cartKey) {
      if (widget.cartModel != null) {
        final model = widget.cartModel!;
        setState(() {
          // ✅ FIX: Safe Deep Copy using fallback list
          firstHalfSelectedAddons = List.from(model.firstHalfSelectedAddons ?? []);
          secondHalfSelectedAddons = List.from(model.secondHalfSelectedAddons ?? []);

          firstHalfSelect = model.firstHalfSelect;
          firstHalfSelectedName = model.firstHalfSelectedName;
          firstHalfSelectedVariant = model.firstHalfSelectedVariant;
          firstHalfSelectedPrice = model.firstHalfSelectedPrice;

          secondHalfSelect = model.secondHalfSelect;
          secondHalfSelectedName = model.secondHalfSelectedName;
          secondHalfSelectedVariant = model.secondHalfSelectedVariant;
          secondHalfSelectedPrice = model.secondHalfSelectedPrice;

          firstHalfSelectedRemoveItems.clear();
          firstHalfSelectedRemoveItems.addAll(model.firstHalfSelectedRemoveItems ?? []);

          secondHalfSelectedRemoveItems.clear();
          secondHalfSelectedRemoveItems.addAll(model.secondHalfSelectedRemoveItems ?? []);
        });

        WidgetsBinding.instance.addPostFrameCallback((_) {
          final priceProvider = Provider.of<HalfNHalfPriceProvider>(context, listen: false);
          priceProvider.clearAll();

          if (firstHalfSelectedPrice != null) {
            priceProvider.setFirstHalfBasePrice(double.parse(firstHalfSelectedPrice!));
          }
          if (secondHalfSelectedPrice != null) {
            priceProvider.setSecondHalfBasePrice(double.parse(secondHalfSelectedPrice!));
          }

          final processedFirstAddons = <String>{};
          final processedSecondAddons = <String>{};
          for (var foodItem in widget.foodListData) {
            for (var addOn in foodItem.addonsDataArray) {
              final addonName = addOn.addonsName.toString();
              final addonPrice = double.parse(addOn.addonsPrice.toString());

              if (firstHalfSelectedAddons.contains(addonName) && !processedFirstAddons.contains(addonName)) {
                priceProvider.addFirstHalfAddon(addonPrice);
                processedFirstAddons.add(addonName);
              }
              if (secondHalfSelectedAddons.contains(addonName) && !processedSecondAddons.contains(addonName)) {
                priceProvider.addSecondHalfAddon(addonPrice);
                processedSecondAddons.add(addonName);
              }
            }
          }
        });
      } else {
        // Clear state safely if no model is found
        setState(() {
          firstHalfSelectedAddons.clear();
          secondHalfSelectedAddons.clear();
          firstHalfSelect = null;
          firstHalfSelectedName = null;
          firstHalfSelectedVariant = null;
          firstHalfSelectedPrice = null;
          secondHalfSelect = null;
          secondHalfSelectedName = null;
          secondHalfSelectedVariant = null;
          secondHalfSelectedPrice = null;
          firstHalfSelectedRemoveItems.clear();
          secondHalfSelectedRemoveItems.clear();
        });
        Provider.of<HalfNHalfPriceProvider>(context, listen: false).clearAll();
      }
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
                  _buildBannerPanel(),
                  _buildCustomizationPanel(),
                  const VerticalSpace(height: 100),
                ],
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.fromLTRB(18.0, 16.0, 18.0, 24.0),
                decoration: const BoxDecoration(
                  color: ColorUtils.surface,
                ),
                child: Consumer<HalfNHalfPriceProvider>(
                  builder: (context, priceProvider, child) {
                    return SizedBox(
                      width: double.infinity,
                      height: 58,
                      child: // Locate your ElevatedButton inside the build method:
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorUtils.primaryDark,
                          foregroundColor: ColorUtils.surface,
                          elevation: 0,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),

                        onPressed: () {
                          final box = HiveBoxes.halfNHalfCartDB();

                          if (firstHalfSelect == null          || secondHalfSelect == null          ||
                              firstHalfSelectedName == null    || secondHalfSelectedName == null    ||
                              firstHalfSelectedVariant == null || secondHalfSelectedVariant == null ||
                              firstHalfSelectedPrice == null   || secondHalfSelectedPrice == null) {
                            return;
                          }

                          final model = HalfNHalfModelForCart(
                            firstHalfSelectedAddons: List.from(firstHalfSelectedAddons),
                            secondHalfSelectedAddons: List.from(secondHalfSelectedAddons),
                            // firstHalfSelectedAddons: firstHalfSelectedAddons,
                            // secondHalfSelectedAddons: secondHalfSelectedAddons,
                            firstHalfSelect: firstHalfSelect,
                            firstHalfSelectedName: firstHalfSelectedName,
                            firstHalfSelectedVariant: firstHalfSelectedVariant,
                            firstHalfSelectedPrice: firstHalfSelectedPrice,
                            secondHalfSelect: secondHalfSelect,
                            secondHalfSelectedName: secondHalfSelectedName,
                            secondHalfSelectedVariant: secondHalfSelectedVariant,
                            secondHalfSelectedPrice: secondHalfSelectedPrice,
                            firstHalfSelectedRemoveItems: firstHalfSelectedRemoveItems.toList(),
                            secondHalfSelectedRemoveItems: secondHalfSelectedRemoveItems.toList(),
                            productName: widget.pName,
                            totalPrice: priceProvider.totalPrice.toStringAsFixed(2),
                            productId: widget.productId,
                            productDesc: widget.productDesc,
                            addAndEditItemCount: widget.cartModel?.addAndEditItemCount ?? "1",
                            addAndEditNote: widget.cartModel?.addAndEditNote,
                          );

                          if (widget.cartKey != null) {
                            // UPDATE EXISTING CART ITEM
                            box.put(widget.cartKey, model);
                          } else {
                            // ADD NEW ITEM TO CART
                            box.add(model);
                          }

                          // --- LOCAL STATE RESET (UNSELECT EVERYTHING) ---
                          setState(() {
                            firstHalfSelect = null;
                            firstHalfSelectedName = null;
                            firstHalfSelectedVariant = null;
                            firstHalfSelectedPrice = null;
                            firstHalfSelectedAddons.clear();
                            firstHalfSelectedRemoveItems.clear();

                            secondHalfSelect = null;
                            secondHalfSelectedName = null;
                            secondHalfSelectedVariant = null;
                            secondHalfSelectedPrice = null;
                            secondHalfSelectedAddons.clear();
                            secondHalfSelectedRemoveItems.clear();
                          });

                          // Notify the parent view context to close or switch screens safely
                          widget.onSaveSuccess();


                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TextWidget(
                              text: widget.cartKey != null
                                  ? 'Update Cart ${priceProvider.totalPrice.toStringAsFixed(2)}'
                                  : 'Add To Cart ${priceProvider.totalPrice.toStringAsFixed(2)}',
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              textColor: ColorUtils.surface,
                            ),
                            const HorizontalSpace(width: 8),
                            const Icon(Icons.shopping_bag_outlined, size: 20),
                          ],
                        ),
                      ),
                    );
                  },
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
  Widget _buildBannerPanel() {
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
                              text: widget.pName,
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              textColor: ColorUtils.surface,
                              letterSpacing: -0.5,
                            ),
                            const VerticalSpace(height: 6),
                            TextWidget(
                              text: widget.productDesc.isNotEmpty ? widget.productDesc : 'Delicious half and half flavor customizations made explicitly to your liking.',
                              textColor: ColorUtils.grey300,
                              fontSize: 13,
                              height: 1.3,
                              maxLine: 2,
                            ),
                          ],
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
  // Half & Half Customization Panel
  // ==========================================
  Widget _buildCustomizationPanel() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18.0, 24.0, 18.0, 0.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          /// --- First Half Selection Section ---
          const TextWidget(
            text: 'First Half Flavor Selection',
            fontSize: 16,
            fontWeight: FontWeight.w700,
            textColor: ColorUtils.grey700,
          ),
          const VerticalSpace(height: 4),
          const TextWidget(
            text: 'Please select one base option from the list below',
            fontSize: 13,
            textColor: ColorUtils.grey500,
          ),
          const VerticalSpace(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: widget.foodListData.map((foodListData) {
              final isSelected = firstHalfSelect == foodListData.name;
              return InkWell(
                onTap: () {
                  setState(() {
                    firstHalfSelect = foodListData.name;
                    firstHalfSelectedName = foodListData.name;
                    firstHalfSelectedVariant = widget.variant;
                    firstHalfSelectedPrice = foodListData.price;
                  });
                  Provider.of<HalfNHalfPriceProvider>(context, listen: false).setFirstHalfBasePrice(double.parse(foodListData.price.toString()));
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
                        text: "${foodListData.name} (${widget.variant}) \$${foodListData.price}",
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
          const VerticalSpace(height: 20),

          /// --- First Half Modifiers (Addons / Removes) ---
          if (firstHalfSelect != null) ...[
            const TextWidget(
              text: 'First Half Addons',
              fontSize: 14,
              fontWeight: FontWeight.w700,
              textColor: ColorUtils.grey600,
            ),
            const VerticalSpace(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: () {
                final shownAddons = <String>{};
                List<Widget> widgets = [];
                for (var foodItem in widget.foodListData) {
                  for (var addOn in foodItem.addonsDataArray) {
                    final addonName = addOn.addonsName.toString();
                    if (shownAddons.contains(addonName)) continue;
                    shownAddons.add(addonName);

                    final bool isAddonSelected = firstHalfSelectedAddons.contains(addonName);
                    widgets.add(
                      InkWell(
                        onTap: () {
                          final priceProvider = Provider.of<HalfNHalfPriceProvider>(context, listen: false);
                          final addonPrice = double.parse(addOn.addonsPrice.toString());
                          setState(() {
                            if (isAddonSelected) {
                              firstHalfSelectedAddons.remove(addonName);
                              priceProvider.removeFirstHalfAddon(addonPrice);
                            } else {
                              firstHalfSelectedAddons.add(addonName);
                              priceProvider.addFirstHalfAddon(addonPrice);
                            }
                          });
                        },
                        borderRadius: BorderRadius.circular(100),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: isAddonSelected ? ColorUtils.secondaryLight : ColorUtils.surface,
                            borderRadius: BorderRadius.circular(100),
                            border: Border.all(
                              color: isAddonSelected ? ColorUtils.secondary : ColorUtils.border,
                              width: 1.5,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                isAddonSelected ? Icons.check_circle_rounded : Icons.add_circle_outline_rounded,
                                size: 18,
                                color: isAddonSelected ? ColorUtils.secondary : ColorUtils.grey400,
                              ),
                              const HorizontalSpace(width: 8),
                              TextWidget(
                                text: '$addonName (+\$${addOn.addonsPrice})',
                                fontSize: 13,
                                fontWeight: isAddonSelected ? FontWeight.w700 : FontWeight.w500,
                                textColor: isAddonSelected ? ColorUtils.secondary : ColorUtils.grey700,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }
                }
                return widgets;
              }(),
            ),
            const VerticalSpace(height: 16),
            const TextWidget(
              text: 'Exclude Ingredients from First Half',
              fontSize: 14,
              fontWeight: FontWeight.w700,
              textColor: ColorUtils.grey600,
            ),
            const VerticalSpace(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (int findex = 0; findex < widget.foodListData.length; findex++)
                  for (int cindex = 0; cindex < widget.foodListData[findex].containsData.length; cindex++)
                    Builder(builder: (context) {
                      final String item = widget.foodListData[findex].containsData[cindex];
                      final bool isRemoved = firstHalfSelectedRemoveItems.contains(item);
                      return InkWell(
                        onTap: () {
                          setState(() {
                            if (isRemoved) {
                              firstHalfSelectedRemoveItems.remove(item);
                            } else {
                              firstHalfSelectedRemoveItems.add(item);
                            }
                          });
                        },
                        borderRadius: BorderRadius.circular(100),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: isRemoved ? ColorUtils.grey100 : ColorUtils.surface,
                            borderRadius: BorderRadius.circular(100),
                            border: Border.all(
                              color: isRemoved ? ColorUtils.error : ColorUtils.border,
                              width: 1.5,
                            ),
                          ),
                          child: TextWidget(
                            text: item,
                            fontSize: 13,
                            fontWeight: isRemoved ? FontWeight.w600 : FontWeight.w500,
                            textColor: isRemoved ? ColorUtils.error : ColorUtils.grey700,
                            textDecoration: isRemoved ? TextDecoration.lineThrough : TextDecoration.none,
                            decorationColor: ColorUtils.error,
                          ),
                        ),
                      );
                    }),
              ],
            ),
            const VerticalSpace(height: 24),
          ],

          /// --- Second Half Selection Section ---
          const TextWidget(
            text: 'Second Half Flavor Selection',
            fontSize: 16,
            fontWeight: FontWeight.w700,
            textColor: ColorUtils.grey700,
          ),
          const VerticalSpace(height: 4),
          const TextWidget(
            text: 'Please select one base option from the list below',
            fontSize: 13,
            textColor: ColorUtils.grey500,
          ),
          const VerticalSpace(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: widget.foodListData.map((foodListData) {
              final isSelected = secondHalfSelect == foodListData.name;
              return InkWell(
                onTap: () {
                  setState(() {
                    secondHalfSelect = foodListData.name;
                    secondHalfSelectedName = foodListData.name;
                    secondHalfSelectedVariant = widget.variant;
                    secondHalfSelectedPrice = foodListData.price;
                  });
                  Provider.of<HalfNHalfPriceProvider>(context, listen: false).setSecondHalfBasePrice(double.parse(foodListData.price.toString()));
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
                        text: "${foodListData.name} (${widget.variant}) \$${foodListData.price}",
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
          const VerticalSpace(height: 20),

          /// --- Second Half Modifiers (Addons / Removes) ---
          if (secondHalfSelect != null) ...[
            const TextWidget(
              text: 'Second Half Addons',
              fontSize: 14,
              fontWeight: FontWeight.w700,
              textColor: ColorUtils.grey600,
            ),
            const VerticalSpace(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: () {
                final shownAddons = <String>{};
                List<Widget> widgets = [];
                for (var foodItem in widget.foodListData) {
                  for (var addOn in foodItem.addonsDataArray) {
                    final addonName = addOn.addonsName.toString();
                    if (shownAddons.contains(addonName)) continue;
                    shownAddons.add(addonName);

                    final bool isAddonSelected = secondHalfSelectedAddons.contains(addonName);
                    widgets.add(
                      InkWell(
                        onTap: () {
                          final priceProvider = Provider.of<HalfNHalfPriceProvider>(context, listen: false);
                          final addonPrice = double.parse(addOn.addonsPrice.toString());
                          setState(() {
                            if (isAddonSelected) {
                              secondHalfSelectedAddons.remove(addonName);
                              priceProvider.removeSecondHalfAddon(addonPrice);
                            } else {
                              secondHalfSelectedAddons.add(addonName);
                              priceProvider.addSecondHalfAddon(addonPrice);
                            }
                          });
                        },
                        borderRadius: BorderRadius.circular(100),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: isAddonSelected ? ColorUtils.secondaryLight : ColorUtils.surface,
                            borderRadius: BorderRadius.circular(100),
                            border: Border.all(
                              color: isAddonSelected ? ColorUtils.secondary : ColorUtils.border,
                              width: 1.5,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                isAddonSelected ? Icons.check_circle_rounded : Icons.add_circle_outline_rounded,
                                size: 18,
                                color: isAddonSelected ? ColorUtils.secondary : ColorUtils.grey400,
                              ),
                              const HorizontalSpace(width: 8),
                              TextWidget(
                                text: '$addonName (+\$${addOn.addonsPrice})',
                                fontSize: 13,
                                fontWeight: isAddonSelected ? FontWeight.w700 : FontWeight.w500,
                                textColor: isAddonSelected ? ColorUtils.secondary : ColorUtils.grey700,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }
                }
                return widgets;
              }(),
            ),
            const VerticalSpace(height: 16),
            const TextWidget(
              text: 'Exclude Ingredients from Second Half',
              fontSize: 14,
              fontWeight: FontWeight.w700,
              textColor: ColorUtils.grey600,
            ),
            const VerticalSpace(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (int findex = 0; findex < widget.foodListData.length; findex++)
                  for (int cindex = 0; cindex < widget.foodListData[findex].containsData.length; cindex++)
                    Builder(builder: (context) {
                      final String item = widget.foodListData[findex].containsData[cindex];
                      final bool isRemoved = secondHalfSelectedRemoveItems.contains(item);
                      return InkWell(
                        onTap: () {
                          setState(() {
                            if (isRemoved) {
                              secondHalfSelectedRemoveItems.remove(item);
                            } else {
                              secondHalfSelectedRemoveItems.add(item);
                            }
                          });
                        },
                        borderRadius: BorderRadius.circular(100),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: isRemoved ? ColorUtils.grey100 : ColorUtils.surface,
                            borderRadius: BorderRadius.circular(100),
                            border: Border.all(
                              color: isRemoved ? ColorUtils.error : ColorUtils.border,
                              width: 1.5,
                            ),
                          ),
                          child: TextWidget(
                            text: item,
                            fontSize: 13,
                            fontWeight: isRemoved ? FontWeight.w600 : FontWeight.w500,
                            textColor: isRemoved ? ColorUtils.error : ColorUtils.grey700,
                            textDecoration: isRemoved ? TextDecoration.lineThrough : TextDecoration.none,
                            decorationColor: ColorUtils.error,
                          ),
                        ),
                      );
                    }),
              ],
            ),
          ],
        ],
      ),
    );
  }
}