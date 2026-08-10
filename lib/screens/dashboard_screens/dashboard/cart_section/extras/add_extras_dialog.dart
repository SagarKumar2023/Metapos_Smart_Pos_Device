import 'package:flutter/material.dart';
import 'package:metapos_mini/utils/Hive_utils/HiveBoxes.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/add_extras_hive_model_for_cart/add_extras_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/error_dialog.dart';
import 'package:metapos_mini/widgets/text_widget.dart';

/// Displays a modern and premium redesigned Add Extras Dialog
void showAddExtrasDialog(BuildContext context) {
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();

  // Local state tracker for Food / Drink selection
  String selectedType = "FOOD";

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) => Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: StatefulBuilder(
        builder: (context, setLocalState) {
          return Container(
            width: 600,
            constraints: const BoxConstraints(maxWidth: 650),
            decoration: BoxDecoration(
              color: ColorUtils.surface,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 40,
                  offset: const Offset(0, 15),
                )
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // --- 1. Premium Header ---
                Padding(
                  padding: const EdgeInsets.fromLTRB(32, 32, 24, 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextWidget(
                            text: 'Add Custom Extras',
                            fontWeight: FontWeight.w900,
                            fontSize: 24,
                            textColor: ColorUtils.textPrimary,
                          ),
                          VerticalSpace(height: 4),
                          TextWidget(
                            text: 'Append additional items to your current order',
                            fontSize: 13,
                            textColor: ColorUtils.textSecondary,
                          ),
                        ],
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close_rounded, color: ColorUtils.grey400, size: 28),
                        style: IconButton.styleFrom(
                          backgroundColor: ColorUtils.grey100,
                          padding: const EdgeInsets.all(8),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ],
                  ),
                ),

                const Divider(height: 1, color: ColorUtils.grey100),

                Flexible(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // --- 2. Type Selector (Pill Style) ---
                        const TextWidget(
                          text: 'ITEM CATEGORY',
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.2,
                          textColor: ColorUtils.textSecondary,
                        ),
                        const VerticalSpace(height: 12),
                        Row(
                          children: [
                            _buildTypePill(
                              label: 'FOOD',
                              icon: Icons.restaurant_rounded,
                              isSelected: selectedType == "FOOD",
                              onTap: () => setLocalState(() => selectedType = "FOOD"),
                            ),
                            const HorizontalSpace(width: 16),
                            _buildTypePill(
                              label: 'DRINK',
                              icon: Icons.local_drink_rounded,
                              isSelected: selectedType == "DRINK",
                              onTap: () => setLocalState(() => selectedType = "DRINK"),
                            ),
                          ],
                        ),
                        const VerticalSpace(height: 32),

                        // --- 3. Input Fields ---
                        _buildInputField(
                          label: 'DESCRIPTION',
                          controller: descriptionController,
                          hint: 'Enter item name or description...',
                        ),
                        const VerticalSpace(height: 24),

                        Row(
                          children: [
                            Expanded(
                              child: _buildInputField(
                                label: 'PRICE (\$)',
                                controller: priceController,
                                hint: '0.00',
                                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              ),
                            ),
                            const HorizontalSpace(width: 24),
                            Expanded(
                              child: _buildInputField(
                                label: 'QUANTITY',
                                controller: quantityController,
                                hint: '1',
                                keyboardType: TextInputType.number,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // --- 4. Bottom Actions ---
                Padding(
                  padding: const EdgeInsets.fromLTRB(32, 0, 32, 32),
                  child: SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: () async {
                        final description = descriptionController.text.trim();
                        final priceText = priceController.text.trim();
                        final quantityText = quantityController.text.trim();

                        // 1. Individual Fields Validation Checks
                        if (description.isEmpty) {
                          ErrorDialog(alertName: "Error",alertMessage:  "Please Enter Description");
                          return;
                        }

                        if (priceText.isEmpty) {
                          ErrorDialog(alertName: "Error",alertMessage:  "Please Enter price");
                          return;
                        }

                        if (quantityText.isEmpty) {
                          ErrorDialog(alertName: "Error",alertMessage:  "Please Enter Quantity");
                          return;
                        }

                        // 2. Data Parsing
                        final double parsedPrice = double.tryParse(priceText) ?? 0.0;
                        final int parsedQuantity = int.tryParse(quantityText) ?? 1;

                        // 3. Add data into Hive Box
                        final extraItem = AddExtrasHiveModelForCart(
                          selectedType: selectedType,
                          description: description,
                          price: parsedPrice,
                          quantity: parsedQuantity,
                        );

                        final box = HiveBoxes.addExtrasDB();
                        await box.add(extraItem);

                        // 4. Close the dialog after successful entry
                        if (context.mounted) {
                          Navigator.pop(context);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorUtils.primary,
                        foregroundColor: Colors.white,
                        elevation: 8,
                        shadowColor: ColorUtils.primary.withOpacity(0.4),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.add_circle_outline_rounded, size: 20),
                          HorizontalSpace(width: 12),
                          TextWidget(
                            text: 'Add to Order',
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                            textColor: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    ),
  );
}

/// Helper component for input fields
Widget _buildInputField({
  required String label,
  required TextEditingController controller,
  required String hint,
  TextInputType? keyboardType,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      TextWidget(
        text: label,
        fontSize: 11,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.2,
        textColor: ColorUtils.textSecondary,
      ),
      const VerticalSpace(height: 10),
      TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: ColorUtils.textPrimary),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: ColorUtils.grey400, fontSize: 14, fontWeight: FontWeight.normal),
          filled: true,
          fillColor: ColorUtils.grey50,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: ColorUtils.grey200, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: ColorUtils.primary, width: 2),
          ),
        ),
      ),
    ],
  );
}

/// Helper component for type selection pills
Widget _buildTypePill({
  required String label,
  required IconData icon,
  required bool isSelected,
  required VoidCallback onTap,
}) {
  return Expanded(
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? ColorUtils.primary : ColorUtils.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? ColorUtils.primary : ColorUtils.grey200,
            width: 1.5,
          ),
          boxShadow: isSelected ? [
            BoxShadow(
              color: ColorUtils.primary.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ] : [],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 20,
              color: isSelected ? Colors.white : ColorUtils.textSecondary,
            ),
            const HorizontalSpace(width: 12),
            TextWidget(
              text: label,
              fontWeight: FontWeight.w800,
              fontSize: 14,
              textColor: isSelected ? Colors.white : ColorUtils.textSecondary,
            ),
          ],
        ),
      ),
    ),
  );
}