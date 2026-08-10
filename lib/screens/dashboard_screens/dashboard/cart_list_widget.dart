import 'package:flutter/material.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/categories_ui_screens/cart_component_widget/counter_button.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/categories_ui_screens/cart_component_widget/quantity_button.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/text_widget.dart';
import 'package:metapos_mini/widgets/textfield_widget.dart';

class CartListWidget extends StatefulWidget {
  const CartListWidget({super.key});

  @override
  State<CartListWidget> createState() => _CartListWidgetState();
}

class _CartListWidgetState extends State<CartListWidget> {
  // Dynamic list in State updates instantaneously when changes are applied
  final List<Map<String, dynamic>> cartItems = [
    {
      'name': 'Original Chess Meat Burger With Chips',
      'price': 23.99,
      'qty': 1,
      'type': 'Non Veg',
      'note': '',
    },
    {
      'name': 'Fresh Orange Juice With Basil Seed No Sugar',
      'price': 12.99,
      'qty': 1,
      'type': 'Veg',
      'note': 'Less ice, no extra syrup',
    },
    {
      'name': 'Meat Sushi Maki With Tuna & Shrimp',
      'price': 9.99,
      'qty': 2,
      'type': 'Non Veg',
      'note': '',
    },
    {
      'name': 'Tacos Salsa With Chickens Grilled',
      'price': 14.99,
      'qty': 1,
      'type': 'Non Veg',
      'note': '',
    },
  ];

  void _showEditDialog(BuildContext context, int index) {
    final qtyController = TextEditingController(
        text: cartItems[index]['qty'].toString());
    final priceController = TextEditingController(
        text: cartItems[index]['price'].toString());
    final noteController = TextEditingController(
        text: cartItems[index]['note'] ?? '');

    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.4),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            // Helper functions to handle immediate state updates inside the builder
            void updateQuantity(int change) {
              int currentQty = int.tryParse(qtyController.text) ?? 1;
              int newQty = currentQty + change;
              if (newQty >= 1) {
                setDialogState(() {
                  qtyController.text = newQty.toString();
                });
              }
            }

            return AlertDialog(
              backgroundColor: ColorUtils.surface,
              surfaceTintColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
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
                        child: const Icon(Icons.tune_rounded, size: 20,
                            color: ColorUtils.secondary),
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
                      text: cartItems[index]['name'],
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

                    // Modern Quantity Multiplier Picker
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

                    // Price Modification Field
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
                        keyboardType: const TextInputType.numberWithOptions(
                            decimal: true),
                        hintText: "Enter custom unit price",
                        fillColor: ColorUtils.grey50,
                        enableBorderColor: ColorUtils.border,
                        focusBorderColor: ColorUtils.primary,
                      ),
                    ),
                    const VerticalSpace(height: 16),

                    // Special Instructions Section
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
                        onTap: () {
                          setState(() {
                            cartItems[index]['qty'] =
                                int.tryParse(qtyController.text) ??
                                    cartItems[index]['qty'];
                            cartItems[index]['price'] =
                                double.tryParse(priceController.text) ??
                                    cartItems[index]['price'];
                            cartItems[index]['note'] =
                                noteController.text.trim();
                          });
                          Navigator.pop(context);
                        },
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          height: 44,
                          decoration: BoxDecoration(
                            color: ColorUtils.sale,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: ColorUtils.sale.withOpacity(0.15),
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
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: cartItems.length,
      shrinkWrap: true,
      separatorBuilder: (_, __) => Container(
            height: 1,
            margin: const EdgeInsets.symmetric(vertical: 4),
            color: const Color(0xFFF3F4F6),
      ),
      itemBuilder: (context, index) {
        final item = cartItems[index];
        final double itemPrice = item['price'] ?? 0.0;
        final int itemQty = item['qty'] ?? 0;
        final double totalPrice = itemPrice * itemQty;
        final String noteText = item['note'] ?? '';
        final bool isVeg = item['type'] == 'Veg';

        return InkWell(
          key: ValueKey(item['name'] + index.toString()),
          // Add a key to help Flutter track the widget
          onTap: () => _showEditDialog(context, index),
          splashColor: ColorUtils.grey100,
          highlightColor: Colors.transparent,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextWidget(
                        text: item['name'],
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        textColor: ColorUtils.textPrimary,
                        // Updated to use ColorUtils
                        maxLine: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const VerticalSpace(height: 4),
                      TextWidget(
                        text: '\$${itemPrice.toStringAsFixed(2)}',
                        fontSize: 11,
                        textColor: ColorUtils.textSecondary, // Updated
                      ),
                      if (noteText.isNotEmpty) ...[
                        const VerticalSpace(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.sticky_note_2_outlined, size: 10,
                                color: ColorUtils.success),
                            const HorizontalSpace(width: 4),
                            Expanded(
                              child: TextWidget(
                                text: noteText,
                                fontSize: 11,
                                textColor: ColorUtils.success,
                                // Updated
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

                // Actions Block
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    TextWidget(
                      text: '\$${totalPrice.toStringAsFixed(2)}',
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      textColor: ColorUtils.textPrimary,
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
                                onTap: () {
                                  if (itemQty > 1) {
                                    setState(() => item['qty'] = itemQty - 1);
                                  } else {
                                    _removeItem(index);
                                  }
                                },
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 4),
                                child: TextWidget(
                                  text: '$itemQty',
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  textColor: ColorUtils.textPrimary,
                                ),
                              ),
                              QuantityButton(
                                icon: Icons.add,
                                onTap: () =>
                                    setState(() => item['qty'] = itemQty + 1),
                              ),
                            ],
                          ),
                        ),
                        const HorizontalSpace(width: 8),
                        // Delete Button
                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () => _removeItem(index),
                            borderRadius: BorderRadius.circular(6),
                            child: Container(
                              height: 28,
                              width: 28,
                              decoration: BoxDecoration(
                                color: ColorUtils.error.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Icon(Icons.delete_outline_rounded,
                                  size: 16, color: ColorUtils.error),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _removeItem(int index) {
    if (index >= 0 && index < cartItems.length) {
      setState(() {
        cartItems.removeAt(index);
      });
    }
  }
}