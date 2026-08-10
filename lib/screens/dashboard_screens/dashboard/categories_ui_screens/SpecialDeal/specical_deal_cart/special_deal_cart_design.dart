import 'package:flutter/material.dart';
import 'package:metapos_mini/screens/controller/special_deal_price_controller.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/categories_ui_screens/cart_component_widget/counter_button.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/categories_ui_screens/cart_component_widget/quantity_button.dart';
import 'package:metapos_mini/utils/Hive_utils/HiveBoxes.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/specialDeal_hive_model_for_cart/specialDeal_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/text_widget.dart';
import 'package:metapos_mini/widgets/textfield_widget.dart';
import 'package:metapos_mini/screens/controller/hold_customer_details_before_pay_now_controller.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';

class SpecialDealCartDesign extends StatefulWidget {

  final VoidCallback afterDelete;
  final Function(SpecialDealHiveModelForCart cartItem, dynamic key)? onSpecialDealCartItemEditTap;

  const SpecialDealCartDesign({
    super.key,
    this.onSpecialDealCartItemEditTap, required this.afterDelete,
  });

  @override
  State<SpecialDealCartDesign> createState() => _SpecialDealCartDesignState();
}

class _SpecialDealCartDesignState extends State<SpecialDealCartDesign> {

  @override
  Widget build(BuildContext context) {
    final specialDealController = context.watch<SpecialDealsPriceCartController>();

    return ValueListenableBuilder(
      valueListenable: HiveBoxes.specialDealCartDB().listenable(),
      builder: (innerContext, Box box, _) {
        final modelList = box.values.toList().cast<SpecialDealHiveModelForCart>();
        final cartList = box.values.toList();
        final keysList = box.keys.toList();

        WidgetsBinding.instance.addPostFrameCallback((_) {
          specialDealController.specialDealsInitialize(modelList);
          Provider.of<HoldCustomerDetailsBeforePayNowController>(context, listen: false)
              .setSpecialDealItem(modelList);
        });

        if (modelList.isEmpty) return const SizedBox.shrink();

        return Column(
          children: [
            ListView.separated(
              itemCount: modelList.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              separatorBuilder: (_, __) => Container(
                height: 1,
                margin: const EdgeInsets.symmetric(vertical: 4),
                color: const Color(0xFFF3F4F6),
              ),
              itemBuilder: (context, index) {
                final item = modelList[index];
                final double itemPrice = double.tryParse(item.dealPrice.toString()) ?? 0.0;
                final int itemQty = int.tryParse(item.addAndEditItemCount ?? '') ?? 1;
                final double totalPrice = itemPrice * itemQty;
                final String noteText = item.addAndEditNote ?? '';

                final cartItem = cartList[index];
                final itemKey = keysList[index];

                return InkWell(
                  onTap: () {
                    if (widget.onSpecialDealCartItemEditTap != null) {
                      widget.onSpecialDealCartItemEditTap!(cartItem, itemKey);
                    }
                  },
                  key: ValueKey("${item.dealPrice}_$index"),
                  splashColor: ColorUtils.grey100,
                  highlightColor: Colors.transparent,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 2),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TextWidget(
                                    text: item.dealName,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    textColor: ColorUtils.textPrimary,
                                    maxLine: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const VerticalSpace(height: 4),
                                  TextWidget(
                                    text: '\$${itemPrice.toStringAsFixed(2)}',
                                    fontSize: 11,
                                    textColor: ColorUtils.textSecondary,
                                  ),
                                  if (noteText.isNotEmpty) ...[
                                    const VerticalSpace(height: 4),
                                    Row(
                                      children: [
                                        const Icon(Icons.sticky_note_2_outlined, size: 10, color: ColorUtils.warning), // Changed to warning amber
                                        const HorizontalSpace(width: 4),
                                        Expanded(
                                          child: TextWidget(
                                            text: noteText,
                                            fontSize: 11,
                                            textColor: ColorUtils.warning, // Warning amber provides perfect note contrast
                                            fontWeight: FontWeight.w500,
                                            maxLine: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            const HorizontalSpace(width: 16),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Row(
                                  children: [
                                    TextWidget(
                                      text: '\$${totalPrice.toStringAsFixed(2)}',
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      textColor: ColorUtils.textPrimary,
                                    ),
                                    const HorizontalSpace(width: 10),
                                    Material(
                                      color: Colors.transparent,
                                      child: InkWell(
                                        onTap: () {
                                          final qtyController = TextEditingController(text: item.addAndEditItemCount ?? "1");
                                          final priceController = TextEditingController(text: itemPrice.toStringAsFixed(2));
                                          final noteController = TextEditingController(text: item.addAndEditNote ?? '');

                                          showDialog(
                                            context: context,
                                            barrierColor: Colors.black.withOpacity(0.4),
                                            builder: (context) {
                                              return StatefulBuilder(
                                                builder: (context, setDialogState) {
                                                  void updateQuantity(int change) async {
                                                    int currentQty = int.tryParse(qtyController.text) ?? 1;
                                                    int newQty = currentQty + change;

                                                    if (newQty >= 1) {
                                                      qtyController.text = newQty.toString();
                                                      await item.updateItemCount(newQty.toString());

                                                      setDialogState(() {});
                                                      setState(() {});
                                                    }
                                                  }

                                                  return AlertDialog(
                                                    backgroundColor: ColorUtils.surface,
                                                    surfaceTintColor: Colors.transparent,
                                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                                    titlePadding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
                                                    title: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Container(
                                                              padding: const EdgeInsets.all(8),
                                                              decoration: BoxDecoration(
                                                                color: ColorUtils.secondaryLight,
                                                                borderRadius: BorderRadius.circular(10),
                                                              ),
                                                              child: const Icon(Icons.tune_rounded, size: 20, color: ColorUtils.secondary),
                                                            ),
                                                            const HorizontalSpace(width: 12),
                                                            const TextWidget(
                                                              text: "Modify Item Details",
                                                              fontSize: 16,
                                                              fontWeight: FontWeight.bold,
                                                              textColor: ColorUtils.textPrimary,
                                                            ),
                                                          ],
                                                        ),
                                                        const VerticalSpace(height: 12),
                                                        Container(
                                                          width: double.infinity,
                                                          padding: const EdgeInsets.all(10),
                                                          decoration: BoxDecoration(
                                                            color: ColorUtils.grey50,
                                                            borderRadius: BorderRadius.circular(10),
                                                            border: Border.all(color: ColorUtils.border),
                                                          ),
                                                          child: TextWidget(
                                                            text: item.dealName,
                                                            fontSize: 13,
                                                            fontWeight: FontWeight.w600,
                                                            textColor: ColorUtils.textPrimary,
                                                            maxLine: 2,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                                                    content: SingleChildScrollView(
                                                      child: Column(
                                                        mainAxisSize: MainAxisSize.min,
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          const VerticalSpace(height: 8),
                                                          const TextWidget(
                                                            text: "Quantity",
                                                            fontSize: 12,
                                                            fontWeight: FontWeight.bold,
                                                            textColor: ColorUtils.textSecondary,
                                                          ),
                                                          const VerticalSpace(height: 6),
                                                          Row(
                                                            children: [
                                                              CounterButton(
                                                                icon: Icons.remove_rounded,
                                                                onTap: () => updateQuantity(-1),
                                                              ),
                                                              Expanded(
                                                                child: Container(
                                                                  height: 44,
                                                                  margin: const EdgeInsets.symmetric(horizontal: 8),
                                                                  alignment: Alignment.center,
                                                                  decoration: BoxDecoration(
                                                                    color: ColorUtils.grey50,
                                                                    borderRadius: BorderRadius.circular(10),
                                                                    border: Border.all(color: ColorUtils.border),
                                                                  ),
                                                                  child: TextField(
                                                                    controller: qtyController,
                                                                    keyboardType: TextInputType.number,
                                                                    textAlign: TextAlign.center,
                                                                    style: const TextStyle(
                                                                      fontSize: 15,
                                                                      fontWeight: FontWeight.bold,
                                                                      color: ColorUtils.textPrimary,
                                                                    ),
                                                                    decoration: const InputDecoration(
                                                                      border: InputBorder.none,
                                                                      contentPadding: EdgeInsets.zero,
                                                                    ),
                                                                    onChanged: (val) {
                                                                      setDialogState(() {});
                                                                    },
                                                                  ),
                                                                ),
                                                              ),
                                                              CounterButton(
                                                                icon: Icons.add_rounded,
                                                                onTap: () => updateQuantity(1),
                                                              ),
                                                            ],
                                                          ),
                                                          const VerticalSpace(height: 16),
                                                          const TextWidget(
                                                            text: "Unit Price (\$)",
                                                            fontSize: 12,
                                                            fontWeight: FontWeight.bold,
                                                            textColor: ColorUtils.textSecondary,
                                                          ),
                                                          const VerticalSpace(height: 6),
                                                          SizedBox(
                                                            height: 44,
                                                            child: TextFieldWidget(
                                                              controller: priceController,
                                                              borderRadius: 10,
                                                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                                              hintText: "Enter custom unit price",
                                                              fillColor: ColorUtils.grey50,
                                                              enableBorderColor: ColorUtils.border,
                                                              focusBorderColor: ColorUtils.primary,
                                                            ),
                                                          ),
                                                          const VerticalSpace(height: 16),
                                                          const TextWidget(
                                                            text: "Special Request Notes",
                                                            fontSize: 12,
                                                            fontWeight: FontWeight.bold,
                                                            textColor: ColorUtils.textSecondary,
                                                          ),
                                                          const VerticalSpace(height: 6),
                                                          TextFieldWidget(
                                                            controller: noteController,
                                                            borderRadius: 10,
                                                            maxLines: 2,
                                                            hintText: "e.g., Extra sauce, no onions, well done...",
                                                            fillColor: ColorUtils.grey50,
                                                            enableBorderColor: ColorUtils.border,
                                                            focusBorderColor: ColorUtils.primary,
                                                          ),
                                                          const VerticalSpace(height: 14),
                                                        ],
                                                      ),
                                                    ),
                                                    actionsPadding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                                                    actions: [
                                                      Row(
                                                        children: [
                                                          Expanded(
                                                            child: InkWell(
                                                              onTap: () => Navigator.pop(context),
                                                              borderRadius: BorderRadius.circular(12),
                                                              child: Container(
                                                                height: 44,
                                                                decoration: BoxDecoration(
                                                                  color: ColorUtils.grey100,
                                                                  borderRadius: BorderRadius.circular(12),
                                                                ),
                                                                alignment: Alignment.center,
                                                                child: const TextWidget(
                                                                  text: "Cancel",
                                                                  textColor: ColorUtils.textSecondary,
                                                                  fontWeight: FontWeight.bold,
                                                                  fontSize: 13,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          const HorizontalSpace(width: 10),
                                                          Expanded(
                                                            child: InkWell(
                                                              onTap: () async {
                                                                int parsedQty = int.tryParse(qtyController.text) ?? 1;
                                                                if (parsedQty < 1) parsedQty = 1;

                                                                final double parsedPrice = double.tryParse(priceController.text) ?? 0.0;
                                                                final updatedPrice = parsedPrice.toStringAsFixed(2);
                                                                final updatedNote = noteController.text.trim();

                                                                item.addAndEditItemCount = parsedQty.toString();
                                                                item.dealPrice = updatedPrice;
                                                                item.addAndEditNote = updatedNote;

                                                                await item.save();

                                                                if (context.mounted) {
                                                                  setState(() {});
                                                                  Navigator.pop(context);
                                                                }
                                                              },
                                                              borderRadius: BorderRadius.circular(12),
                                                              child: Container(
                                                                height: 44,
                                                                decoration: BoxDecoration(
                                                                  color: ColorUtils.primary, // Changed from sale to brand Indigo
                                                                  borderRadius: BorderRadius.circular(12),
                                                                  boxShadow: [
                                                                    BoxShadow(
                                                                      color: ColorUtils.primary.withOpacity(0.15),
                                                                      blurRadius: 6,
                                                                      offset: const Offset(0, 3),
                                                                    )
                                                                  ],
                                                                ),
                                                                alignment: Alignment.center,
                                                                child: const TextWidget(
                                                                  text: "Apply Changes",
                                                                  textColor: ColorUtils.surface,
                                                                  fontWeight: FontWeight.bold,
                                                                  fontSize: 13,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  );
                                                },
                                              );
                                            },
                                          );
                                        },
                                        borderRadius: BorderRadius.circular(6),
                                        child: Container(
                                          height: 28,
                                          width: 28,
                                          decoration: BoxDecoration(
                                            color: ColorUtils.primaryLight, // Changed from success opacity to clean brand Indigo Light
                                            borderRadius: BorderRadius.circular(6),
                                          ),
                                          child: const Icon(Icons.edit, size: 16, color: ColorUtils.primary), // Changed to core Primary color
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const VerticalSpace(height: 8),
                                Row(
                                  children: [
                                    Container(
                                      height: 28,
                                      decoration: BoxDecoration(
                                        color: ColorUtils.grey100,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          QuantityButton(
                                            icon: Icons.remove,
                                            onTap: () async {
                                              if (itemQty > 1) {
                                                await item.updateItemCount((itemQty - 1).toString());
                                                setState(() {});
                                              }
                                            },
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 4),
                                            child: TextWidget(
                                              text: item.addAndEditItemCount ?? '1',
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                              textColor: ColorUtils.textPrimary,
                                            ),
                                          ),
                                          QuantityButton(
                                            icon: Icons.add,
                                            onTap: () async {
                                              await item.updateItemCount((itemQty + 1).toString());
                                              setState(() {});
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                    const HorizontalSpace(width: 8),
                                    Material(
                                      color: Colors.transparent,
                                      child: InkWell(
                                        onTap: () async {
                                          if (index >= 0 && index < modelList.length) {
                                            final itemToDelete = modelList[index];
                                            await itemToDelete.delete();
                                            setState(() {});
                                          }
                                          widget.afterDelete();
                                        },
                                        borderRadius: BorderRadius.circular(6),
                                        child: Container(
                                          height: 28,
                                          width: 28,
                                          decoration: BoxDecoration(
                                            color: ColorUtils.error.withOpacity(0.1),
                                            borderRadius: BorderRadius.circular(6),
                                          ),
                                          child: const Icon(Icons.delete_outline_rounded, size: 16, color: ColorUtils.error),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        const VerticalSpace(height: 2),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: List.generate(item.variantName.length, (index) {
                            final variant = item.variantName[index];
                            final count = item.dealNumberOfItem[index];
                            final food = item.selectedDealFood[index];
                            final category = item.dealType[index];
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const VerticalSpace(height: 5),
                                TextWidget(
                                  text: "$count x $variant $category",
                                  fontSize: 13, // Reduced to blend uniformly with other deal cards
                                  textColor: ColorUtils.textPrimary,
                                  fontWeight: FontWeight.w600,
                                ),
                                const VerticalSpace(height: 3),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const TextWidget(
                                      text: "Added: ",
                                      fontSize: 12,
                                      textColor: ColorUtils.textSecondary, // Neutral label color
                                      fontWeight: FontWeight.w600,
                                    ),
                                    Expanded(
                                      child: TextWidget(
                                        text: food,
                                        fontSize: 12,
                                        textColor: ColorUtils.primary, // Primary brand color cleanly displays item components
                                        softSwap: true,
                                        overflow: TextOverflow.visible,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                );
              },
            )
          ],
        );
      },
    );
  }
}