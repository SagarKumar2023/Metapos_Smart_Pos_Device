import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:metapos_mini/models/CategoryModel.dart';
import 'package:metapos_mini/screens/controller/getProductDetailsController.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/categories_ui_screens/ALL/otherData_FoodList_with_details_Loader_blueprint.dart';
import 'package:metapos_mini/utils/Hive_utils/HiveBoxes.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/otherData_hive_model_for_cart/otherData_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/preference/pref_utils.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/text_widget.dart';
import 'package:provider/provider.dart';

class OtherDataFoodListWithDetails extends StatefulWidget {
  late final FoodList? mainFoodItem ;
  final VoidCallback onSaveSuccess;
  final OtherDataHiveModelForCart? editingCartModel;
  final dynamic editingCartKey;
  OtherDataFoodListWithDetails({
    super.key,
    required this.mainFoodItem,
    required this.onSaveSuccess,
    this.editingCartModel,
    this.editingCartKey
  });

  @override
  State<OtherDataFoodListWithDetails> createState() => _OtherDataFoodListWithDetailsState();
}


class _OtherDataFoodListWithDetailsState extends State<OtherDataFoodListWithDetails> {

  List<String> selectedAddons = [];
  List<String> selectedRemove = [];

  double totalAddonPrice = 0.0;
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final provider = Provider.of<GetProductDetailsProvider>(context, listen: false);
      String? foodId = widget.editingCartModel != null
          ? widget.editingCartModel!.foodId?.toString()
          : PrefUtils.getFoodId();
      await provider.getProductDetails(foodId, cartModel: widget.editingCartModel);
      if (widget.editingCartModel != null) {
        setState(() {
          selectedAddons = List<String>.from(widget.editingCartModel!.selectedAddonsList ?? []);
          selectedRemove = List<String>.from(widget.editingCartModel!.selectedRemoveList ?? []);
        });
      }
    });
  }

  @override
  void didUpdateWidget(covariant OtherDataFoodListWithDetails oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.editingCartKey != oldWidget.editingCartKey && widget.editingCartModel != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final provider = Provider.of<GetProductDetailsProvider>(context, listen: false);
        String? foodId = widget.editingCartModel!.foodId?.toString();
        await provider.getProductDetails(foodId, cartModel: widget.editingCartModel);
        setState(() {
          selectedAddons = List<String>.from(widget.editingCartModel!.selectedAddonsList ?? []);
          selectedRemove = List<String>.from(widget.editingCartModel!.selectedRemoveList ?? []);
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<GetProductDetailsProvider>(
      builder: (context,controller, child) {

        final seenAddonNames = <String>{};
        final filteredAddonList = controller.addonDataArray.where((addon) {
          if (seenAddonNames.contains(addon.addonsName)) {
            return false;
          } else {
            seenAddonNames.add(addon.addonsName);
            return true;
          }
        }).toList();

        if (controller.isLoading || controller.productDetailData == null) {
          return OtherDataFoodListWithDetailsLoader();
        }

        final data = controller.productDetailData!;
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
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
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
                                                text: data.name,
                                                fontSize: 20,
                                                fontWeight: FontWeight.w800,
                                                textColor: ColorUtils.surface,
                                                letterSpacing: -0.5,
                                              ),
                                              const VerticalSpace(height: 6),
                                              HtmlTextWidget(title: data.desc)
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
                                            text: data.price,
                                            //${provider.totalPrice.toStringAsFixed(2)}
                                            fontSize: 20,
                                            fontWeight: FontWeight.w800,
                                            textColor: ColorUtils.surface,
                                            letterSpacing: -0.5,
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const VerticalSpace(height: 16),

                        if(controller.variantDataArray.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ...controller.variantDataArray.map((data) {
                                  /// ✅ Auto-select for Large
                                  if (data.variantName == "Large" && controller.variantLargeSelect.isEmpty && data.variantDetail.isNotEmpty) {
                                    WidgetsBinding.instance.addPostFrameCallback((_) {
                                      if (controller.variantLargeSelect.isEmpty) {
                                        controller.variantLargeFunction(
                                          data.variantDetail[0].name,
                                          data.variantDetail[0].price,
                                        );
                                      }
                                    });
                                  }

                                  /// ✅ Auto-select for X-Large
                                  if (data.variantName == "X-Large" && (controller.variantXLargeSelect?.isEmpty ?? true) && data.variantDetail.isNotEmpty) {
                                    WidgetsBinding.instance.addPostFrameCallback((_) {
                                      if ((controller.variantXLargeSelect?.isEmpty ?? true)) {
                                        controller.variantXLargeFunction(data.variantDetail[0].name);
                                      }
                                    });
                                  }

                                  /// 🟢 UI for Large Variant
                                  if (data.variantName == "Large") {
                                    return Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        /// Minimalist Neutral Heading Section
                                        Center(
                                          child: TextWidget(
                                            text: "VARIANT ${data.variantName.toUpperCase()}",
                                            fontSize: 14,
                                            textColor: ColorUtils.grey500, // Light neutral tag color
                                            fontWeight: FontWeight.w600,
                                            letterSpacing: 1.2,
                                          ),
                                        ),
                                        const VerticalSpace(height: 6),

                                        Center(
                                          child: Container(
                                            width: 60,
                                            height: 1,
                                            color: ColorUtils.grey300,
                                          ),
                                        ),
                                        const VerticalSpace(height: 16),

                                        Wrap(
                                          spacing: 10,
                                          runSpacing: 10,
                                          alignment: WrapAlignment.start,
                                          children: data.variantDetail.map((variantDetailsData) {
                                            return variantLargeWidget(
                                              label: variantDetailsData.name,
                                              price: variantDetailsData.price,
                                              controller: controller,
                                            );
                                          }).toList(),
                                        )
                                      ],
                                    );
                                  }
                                  /// 🟢 UI for X-Large Variant
                                  if (data.variantName == "X-Large") {
                                    return Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        VerticalSpace(height: 20),
                                        Center(
                                          child: TextWidget(
                                            text: "VARIANT ${data.variantName.toUpperCase()}",
                                            fontSize: 14,
                                            textColor: ColorUtils.grey500, // Light neutral tag color
                                            fontWeight: FontWeight.w600,
                                            letterSpacing: 1.2,
                                          ),
                                        ),
                                        const VerticalSpace(height: 6),
                                        Center(
                                          child: Container(
                                            width: 60,
                                            height: 1,
                                            color: ColorUtils.grey300,
                                          ),
                                        ),
                                        const VerticalSpace(height: 16),

                                        Wrap(
                                          spacing: 8.0,
                                          runSpacing: 12.0,
                                          children: data.variantDetail.map((variantDetailsData) {
                                            return variantXLargeWidget(
                                              label: variantDetailsData.name,
                                              price: variantDetailsData.price,
                                              controller: controller,
                                            );
                                          }).toList(),
                                        )
                                      ],
                                    );
                                  }

                                  return const SizedBox.shrink(); // Skip others
                                }).toList(),

                                /// 🟡 Options Variant - Only once
                                Builder(
                                  builder: (context) {
                                    final allOptionVariants = controller.variantDataArray
                                        .where((e) => e.variantName == "Options")
                                        .expand((e) => e.variantDetail)
                                        .toList();

                                    final seen = <String>{};
                                    final filteredOptionList = allOptionVariants.where((variant) {
                                      if (seen.contains(variant.name)) return false;
                                      seen.add(variant.name);
                                      return true;
                                    }).toList();

                                    /// ✅ Auto-select first Option (safe)
                                    if (controller.variantOptionSelect == null && filteredOptionList.isNotEmpty) {
                                      WidgetsBinding.instance.addPostFrameCallback((_) {
                                        if (controller.variantOptionSelect == null) {
                                          controller.variantOptionFunction(filteredOptionList.first.name);
                                        }
                                      });
                                    }

                                    if (filteredOptionList.isEmpty) return const SizedBox.shrink();

                                    return Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        VerticalSpace(height: 20),
                                        /// Minimalist Neutral Heading Section
                                        Center(
                                          child: TextWidget(
                                            text: "VARIANT OPTION",
                                            fontSize: 14,
                                            textColor: ColorUtils.grey500,
                                            fontWeight: FontWeight.w600,
                                            letterSpacing: 1.2,
                                          ),
                                        ),
                                        const VerticalSpace(height: 6),

                                        /// Super faint, thin divider that doesn't use the brand colors
                                        Center(
                                          child: Container(
                                            width: 60,
                                            height: 1,
                                            color: ColorUtils.grey300,
                                          ),
                                        ),
                                        const VerticalSpace(height: 16),

                                        Wrap(
                                          spacing: 8.0,
                                          runSpacing: 12.0,
                                          children: filteredOptionList.map((variant) {
                                            return variantOptionWidget(
                                              controller: controller,
                                              label: variant.name,
                                            );
                                          }).toList(),
                                        )
                                      ],
                                    );
                                  },
                                )
                              ],
                            ),
                          ),

                        VerticalSpace(height: 16),
                        if(controller.addonDataArray.isNotEmpty)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// Minimalist Neutral Heading Section
                              Center(
                                child: TextWidget(
                                  text: "ADDONS",
                                  fontSize: 14,
                                  textColor: ColorUtils.grey500,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.2,
                                ),
                              ),
                              const VerticalSpace(height: 6),

                              /// Super faint, thin divider that doesn't use the brand colors
                              Center(
                                child: Container(
                                  width: 60,
                                  height: 1,
                                  color: ColorUtils.grey300,
                                ),
                              ),
                              const VerticalSpace(height: 16),

                              Wrap(
                                spacing: 8.0,
                                runSpacing: 12.0,
                                children: filteredAddonList.map((addonData) {
                                  final String addName = addonData.addonsName.toString();
                                  final String addPrice = addonData.addonsPrice;
                                  final bool isSelected = selectedAddons.contains(addName);

                                  // Extracted tap logic to keep code clean and prevent duplication
                                  void handleTap() {
                                    setState(() {
                                      if (isSelected) {
                                        selectedAddons.remove(addName);
                                        controller.totalAddonPrice -= double.tryParse(addPrice) ?? 0.0;
                                      } else {
                                        selectedAddons.add(addName);
                                        controller.totalAddonPrice += double.tryParse(addPrice) ?? 0.0;
                                      }
                                    });
                                  }

                                  return InkWell(
                                    onTap: handleTap,
                                    borderRadius: BorderRadius.circular(100),
                                    child: AnimatedContainer(
                                      duration: const Duration(milliseconds: 150),
                                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                                          isSelected
                                              ? Icon(
                                            Icons.check_circle_rounded,
                                            size: 16,
                                            color: ColorUtils.primary,
                                          )
                                              : const SizedBox(),
                                          const HorizontalSpace(width: 6),
                                          TextWidget(
                                            text: addName,
                                            fontSize: 14,
                                            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                                            textColor: isSelected ? ColorUtils.primaryDark : ColorUtils.grey700,
                                          ),
                                          const HorizontalSpace(width: 4),
                                          TextWidget(
                                            text: "\$$addPrice",
                                            fontSize: 13,
                                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                                            textColor: isSelected ? ColorUtils.primary : ColorUtils.grey500,
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }).toList(),
                              )
                            ],
                          ),
                        VerticalSpace(height: 10),
                        if(controller.containData.isNotEmpty)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              VerticalSpace(height: 20),
                              /// Minimalist Neutral Heading Section
                              Center(
                                child: TextWidget(
                                  text: "REMOVE",
                                  fontSize: 14,
                                  textColor: ColorUtils.grey500, // Light neutral tag color
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.2,
                                ),
                              ),
                              const VerticalSpace(height: 6),

                              /// Super faint, thin divider that doesn't use the brand colors
                              Center(
                                child: Container(
                                  width: 60,
                                  height: 1,
                                  color: ColorUtils.grey300,
                                ),
                              ),
                              const VerticalSpace(height: 16),

                              Wrap(
                                spacing: 8.0,      // Horizontal space between chips
                                runSpacing: 12.0,  // Vertical space between rows
                                children: controller.containData.map((item) {
                                  final bool isChecked = selectedRemove.contains(item);

                                  void handleTap() {
                                    setState(() {
                                      if (isChecked) {
                                        selectedRemove.remove(item);
                                      } else {
                                        selectedRemove.add(item);
                                      }
                                    });
                                  }

                                  return InkWell(
                                    onTap: handleTap,
                                    borderRadius: BorderRadius.circular(100),
                                    child: AnimatedContainer(
                                      duration: const Duration(milliseconds: 150),
                                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: isChecked ? ColorUtils.primaryLight : ColorUtils.surface,
                                        borderRadius: BorderRadius.circular(100),
                                        border: Border.all(
                                          color: isChecked ? ColorUtils.primary : ColorUtils.border,
                                          width: 1.5,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min, // Allows the Wrap to hug the content tightly
                                        children: [
                                          isChecked
                                              ? Icon(
                                            Icons.check_circle_rounded, // Premium circular check icon
                                            size: 16,
                                            color: ColorUtils.primary,
                                          )
                                              : const SizedBox(),
                                          const HorizontalSpace(width: 6),
                                          TextWidget(
                                            text: item,
                                            fontSize: 14,
                                            fontWeight: isChecked ? FontWeight.w700 : FontWeight.w500,
                                            textColor: isChecked ? ColorUtils.primaryDark : ColorUtils.grey700,
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }).toList(),
                              )
                            ],
                          ),
                        VerticalSpace(height: 100),
                      ],
                    ),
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
                    child:SizedBox(
                      width: double.infinity,
                      height: 58,
                      child: ElevatedButton(
                        onPressed: () {
                          final box = HiveBoxes.otherDataCartDB();

                          // 1. Check karo ki hum edit mode mein hain ya nahi
                          final isEditMode = widget.editingCartKey != null;

                          // 2. Data dynamic uthao (agar edit mode hai toh cart model se, nahi toh mainFoodItem se)
                          final foodId = isEditMode
                              ? widget.editingCartModel?.foodId.toString()
                              : widget.mainFoodItem?.id.toString();

                          final itemName = isEditMode
                              ? widget.editingCartModel?.itemName
                              : widget.mainFoodItem?.name;

                          final itemDesc = isEditMode
                              ? widget.editingCartModel?.itemDesc
                              : widget.mainFoodItem?.desc;
                          final itemPrice = isEditMode
                              ? widget.editingCartModel?.itemPrice
                              : widget.mainFoodItem?.price;
                          
                          log("Item Price :- $itemPrice");

                          final foodIdInt = int.tryParse(foodId.toString() ?? '') ?? 0;
                          final model = OtherDataHiveModelForCart(
                            foodId: foodIdInt,
                            selectedVariantLargeFoodName: controller.variantLargeSelect,
                            selectedVariantLargeFoodPrice: controller.variantSelectedPrice.toString(),
                            selectedVariantOptionFoodName: controller.variantOptionSelect.toString(),
                            selectedAddonsList: selectedAddons,
                            selectedRemoveList: selectedRemove,
                            totalPrice: controller.totalPrice.toStringAsFixed(2),
                            itemName: itemName ?? '',
                            itemDesc: itemDesc ?? '',
                            itemPrice: itemPrice ?? ''
                          );
                          if (isEditMode) {
                            box.put(widget.editingCartKey, model);
                          } else {
                            box.add(model);
                          }
                          widget.onSaveSuccess();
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
                          children: [
                            TextWidget(
                              text: widget.editingCartKey != null
                                  ? 'Update Cart \$${controller.totalPrice.toStringAsFixed(2)}'
                                  : 'Add To Cart \$${controller.totalPrice.toStringAsFixed(2)}',
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              textColor: ColorUtils.surface,
                              letterSpacing: -0.2,
                            ),
                            const HorizontalSpace(width: 8),
                            Icon(
                              widget.editingCartKey != null ? Icons.check_circle_outline : Icons.shopping_bag_outlined,
                              size: 20,
                            ),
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
      },
    );
  }

  Widget variantLargeWidget({
    required GetProductDetailsProvider controller,
    required String label,
    required String price,
  }) {
    final bool isSelected = controller.variantLargeSelect == label;
    return InkWell(
      onTap: () {
        controller.variantLargeFunction(label, price);
      },
      borderRadius: BorderRadius.circular(100),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8), // Adjusted for standard chip proportions
        decoration: BoxDecoration(
          color: isSelected ? ColorUtils.primaryLight : ColorUtils.surface,
          borderRadius: BorderRadius.circular(100),
          border: Border.all(
            color: isSelected ? ColorUtils.primary : ColorUtils.border,
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min, // Essential for the chip to hug its contents
          children: [
            isSelected
                ? Icon(
              Icons.check_circle_rounded, // Premium circular check icon
              size: 16,
              color: ColorUtils.primary,
            )
                : const SizedBox(),
            const HorizontalSpace(width: 6),
            TextWidget(
              text: label,
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              textColor: isSelected ? ColorUtils.primaryDark : ColorUtils.grey700,
            ),
            const HorizontalSpace(width: 4),
            TextWidget(
              text: "\$$price", // Enclosed price cleanly inside the chip body
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              textColor: isSelected ? ColorUtils.primary : ColorUtils.grey500,
            ),
          ],
        ),
      ),
    );
  }


  Widget variantOptionWidget({
    required GetProductDetailsProvider controller,
    required String label,
  }) {
    final bool isSelected = controller.variantOptionSelect == label;
    return InkWell(
      onTap: () {
        controller.variantOptionFunction(label);
      },
      borderRadius: BorderRadius.circular(100),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
            isSelected
                ? Icon(
              Icons.check_circle_rounded, // Premium circular check icon
              size: 16,
              color: ColorUtils.primary,
            )
                : const SizedBox(),
            const HorizontalSpace(width: 6),
            TextWidget(
              text: label,
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              textColor: isSelected ? ColorUtils.primaryDark : ColorUtils.grey700,
            ),
            // const HorizontalSpace(width: 4),
            // TextWidget(
            //   text: "\$$price",
            //   fontSize: 13,
            //   fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            //   textColor: isSelected ? ColorUtils.primary : ColorUtils.grey500,
            // ),
          ],
        ),
      ),
    );
  }

  Widget variantXLargeWidget({
    required GetProductDetailsProvider controller,
    required String label,
    required String price,
  }) {
    final bool isSelected = controller.variantXLargeSelect == label;
    return InkWell(
      onTap: () {
        controller.variantXLargeFunction(label);
      },
      borderRadius: BorderRadius.circular(100),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
            isSelected ? Icon(
              Icons.check_circle_rounded, // Premium circular check icon
              size: 16,
              color: ColorUtils.primary,
            ) : const SizedBox(),
            const HorizontalSpace(width: 6),
            TextWidget(
              text: label,
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              textColor: isSelected ? ColorUtils.primaryDark : ColorUtils.grey700,
            ),
            const HorizontalSpace(width: 4),
            TextWidget(
              text: "\$$price",
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              textColor: isSelected ? ColorUtils.primary : ColorUtils.grey500,
            ),
          ],
        ),
      ),
    );
  }
}