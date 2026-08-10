import 'package:flutter/material.dart';
import 'package:metapos_mini/screens/controller/halfNHalf_price__cart_controller.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/categories_ui_screens/cart_component_widget/counter_button.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/categories_ui_screens/cart_component_widget/quantity_button.dart';
import 'package:metapos_mini/utils/Hive_utils/HiveBoxes.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/halfNHalf_hive_model_for_cart/halfNHalf_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/text_widget.dart';
import 'package:metapos_mini/widgets/textfield_widget.dart';
import 'package:metapos_mini/screens/controller/hold_customer_details_before_pay_now_controller.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HalfNHalfCartUi extends StatefulWidget {
  final VoidCallback afterDelete ;
  final Function(HalfNHalfModelForCart cartItem, dynamic key)? onCartItemEditTap;

  const HalfNHalfCartUi({
    super.key,
    this.onCartItemEditTap, required this.afterDelete,
  });

  @override
  State<HalfNHalfCartUi> createState() => _HalfNHalfCartUiState();
}

class _HalfNHalfCartUiState extends State<HalfNHalfCartUi> {

  @override
  Widget build(BuildContext context) {
    final halfNHalfController = context.watch<HalfNHalfPriceCartController>();

    return ValueListenableBuilder(
      valueListenable: HiveBoxes.halfNHalfCartDB().listenable(),
      builder: (innerContext, Box box, _) {
        final modelList = box.values.toList().cast<HalfNHalfModelForCart>();
        final cartList = box.values.toList();
        final keysList = box.keys.toList();

        /// Avoid duplicate initialization
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (halfNHalfController.halfNHalfQuantities.length != modelList.length) {
            halfNHalfController.halfNHalfInitialize(modelList.length, modelList);
          }
          Provider.of<HoldCustomerDetailsBeforePayNowController>(context, listen: false)
              .setHalfNHalfItem(modelList);
        });

        if (modelList.isEmpty) return const SizedBox.shrink();

        return Column(
          children: [
            ListView.separated(
              itemCount: modelList.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(), // Scroll management ke liye safe
              separatorBuilder: (_, __) => Container(
                height: 1,
                margin: const EdgeInsets.symmetric(vertical: 4),
                color: const Color(0xFFF3F4F6),
              ),
              itemBuilder: (context, index) {
                final item = modelList[index];
                final double itemPrice = double.tryParse(item.totalPrice.toString()) ?? 0.0;
                final int itemQty = int.tryParse(item.addAndEditItemCount ?? '') ?? 1;
                final double totalPrice = itemPrice * itemQty;
                final String noteText = item.addAndEditNote ?? '';
                final cartItem = item;
                final itemKey = item.key;

                return InkWell(
                  onTap: () {
                    if (widget.onCartItemEditTap != null) {
                      widget.onCartItemEditTap!(cartItem, itemKey);
                    }
                  },
                  key: ValueKey("${item.productName}_$index"),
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
                                    text: item.productName,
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
                                        const Icon(Icons.sticky_note_2_outlined, size: 10, color: ColorUtils.warning),
                                        const HorizontalSpace(width: 4),
                                        Expanded(
                                          child: TextWidget(
                                            text: noteText,
                                            fontSize: 11,
                                            textColor: ColorUtils.warning,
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
                                                            text: item.productName,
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
                                                                onTap: () async {
                                                                  int currentQty = int.tryParse(qtyController.text) ?? 1;
                                                                  if (currentQty > 1) {
                                                                    int newQty = currentQty - 1;
                                                                    qtyController.text = newQty.toString();
                                                                    halfNHalfController.halfNHalfDecrement(index, itemPrice);
                                                                    await item.updateItemCount(newQty.toString());
                                                                    setDialogState(() {});
                                                                    setState(() {});
                                                                  }
                                                                },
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
                                                                onTap: () async {
                                                                  int currentQty = int.tryParse(qtyController.text) ?? 1;
                                                                  int newQty = currentQty + 1;
                                                                  qtyController.text = newQty.toString();
                                                                  halfNHalfController.halfNHalfIncrement(index, itemPrice);
                                                                  await item.updateItemCount(newQty.toString());
                                                                  setDialogState(() {});
                                                                  setState(() {});
                                                                },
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
                                                                item.totalPrice = updatedPrice;
                                                                item.addAndEditNote = updatedNote;

                                                                await item.save();
                                                                halfNHalfController.halfNHalfInitialize(modelList.length, modelList);

                                                                if (context.mounted) {
                                                                  setState(() {});
                                                                  Navigator.pop(context);
                                                                }
                                                              },
                                                              borderRadius: BorderRadius.circular(12),
                                                              child: Container(
                                                                height: 44,
                                                                decoration: BoxDecoration(
                                                                  color: ColorUtils.primary,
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
                                            color: ColorUtils.primaryLight,
                                            borderRadius: BorderRadius.circular(6),
                                          ),
                                          child: const Icon(Icons.edit, size: 16, color: ColorUtils.primary),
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
                                                halfNHalfController.halfNHalfDecrement(index, itemPrice);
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
                                              halfNHalfController.halfNHalfIncrement(index, itemPrice);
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
                        const VerticalSpace(height: 8),

                        /// --- First Half Side Block ---
                        TextWidget(
                          text: 'First Half (${item.firstHalfSelectedName ?? ""})',
                          fontSize: 13,
                          textColor: ColorUtils.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                        // Added list display conditional handling
                        if (item.firstHalfSelectedAddons.isNotEmpty) ...[
                          const VerticalSpace(height: 4),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const TextWidget(
                                text: "Added: ",
                                fontSize: 12,
                                textColor: ColorUtils.textSecondary,
                                fontWeight: FontWeight.w600,
                              ),
                              const HorizontalSpace(width: 2),
                              Expanded(
                                child: Wrap(
                                  spacing: 4,
                                  runSpacing: 3,
                                  children: [
                                    for (var addon in item.firstHalfSelectedAddons)
                                      TextWidget(
                                        text: "$addon,",
                                        fontSize: 12,
                                        textColor: ColorUtils.primary,
                                        fontWeight: FontWeight.w400,
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                        // Remove list display conditional handling
                        if (item.firstHalfSelectedRemoveItems.isNotEmpty) ...[
                          const VerticalSpace(height: 4),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const TextWidget(
                                text: "Remove:",
                                fontSize: 12,
                                textColor: ColorUtils.error,
                                fontWeight: FontWeight.w600,
                              ),
                              const HorizontalSpace(width: 5),
                              Expanded(
                                child: Wrap(
                                  spacing: 2,
                                  runSpacing: 2,
                                  children: [
                                    for (var removedItem in item.firstHalfSelectedRemoveItems)
                                      TextWidget(
                                        text: "$removedItem,",
                                        fontSize: 12,
                                        textColor: ColorUtils.error,
                                        fontWeight: FontWeight.w400,
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],

                        const VerticalSpace(height: 8),

                        /// --- Second Half Side Block ---
                        TextWidget(
                          text: 'Second Half (${item.secondHalfSelectedName ?? ""})',
                          fontSize: 13,
                          textColor: ColorUtils.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                        // Added list display conditional handling
                        if (item.secondHalfSelectedAddons.isNotEmpty) ...[
                          const VerticalSpace(height: 4),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const TextWidget(
                                text: "Added: ",
                                fontSize: 12,
                                textColor: ColorUtils.textSecondary,
                                fontWeight: FontWeight.w600,
                              ),
                              const HorizontalSpace(width: 5),
                              Expanded(
                                child: Wrap(
                                  spacing: 4,
                                  runSpacing: 3,
                                  children: [
                                    for (var addonItem in item.secondHalfSelectedAddons)
                                      TextWidget(
                                        text: "$addonItem,",
                                        fontSize: 12,
                                        textColor: ColorUtils.primary,
                                        fontWeight: FontWeight.w400,
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                        // Remove list display conditional handling
                        if (item.secondHalfSelectedRemoveItems.isNotEmpty) ...[
                          const VerticalSpace(height: 4),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const TextWidget(
                                text: "Remove:",
                                fontSize: 12,
                                textColor: ColorUtils.error,
                                fontWeight: FontWeight.w600,
                              ),
                              const HorizontalSpace(width: 5),
                              Expanded(
                                child: Wrap(
                                  spacing: 2,
                                  runSpacing: 2,
                                  children: [
                                    for (var removedItem in item.secondHalfSelectedRemoveItems)
                                      TextWidget(
                                        text: "$removedItem,",
                                        fontSize: 12,
                                        textColor: ColorUtils.error,
                                        fontWeight: FontWeight.w400,
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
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