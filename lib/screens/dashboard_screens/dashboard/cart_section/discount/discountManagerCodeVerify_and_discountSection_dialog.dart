import 'package:flutter/material.dart';
import 'package:metapos_mini/screens/controller/cart_all_Items_total_price_controller.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/error_dialog.dart';
import 'package:metapos_mini/widgets/text_widget.dart';
import 'package:provider/provider.dart';

/// Entry method to initiate the verification workflow.
void showDiscountWorkflow(BuildContext context) {
  _showDiscountManagerCodeVerifyDialog(context);
}

/// 1. Manager Code Verification Dialog - Premium Redesign
void _showDiscountManagerCodeVerifyDialog(BuildContext context) {
  String enteredPasscode = "";

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) => Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: StatefulBuilder(
        builder: (context, setLocalState) {
          void onKeyPress(String value) {
            setLocalState(() {
              if (value == 'clear') {
                if (enteredPasscode.isNotEmpty) {
                  enteredPasscode = enteredPasscode.substring(0, enteredPasscode.length - 1);
                }
              } else if (value == 'check') {
                if (enteredPasscode.isEmpty) {
                  showDialog(
                    context: context,
                    builder: (context) => const ErrorDialog(
                      alertName: "Authentication Failed",
                      alertMessage: "Passcode cannot be empty."
                    )
                  );
                } else if (enteredPasscode == "123456") { // Replace with actual manager passcode logic
                  Navigator.pop(context); 
                  _showDiscountSectionDialog(context); 
                } else {
                  showDialog(
                    context: context,
                    builder: (context) => const ErrorDialog(
                      alertName: "Access Denied",
                      alertMessage: "Incorrect passcode entered."
                    )
                  );
                }
              } else {
                if (enteredPasscode.length < 6) {
                  enteredPasscode += value;
                }
              }
            });
          }

          return Container(
            width: 440,
            padding: const EdgeInsets.symmetric(vertical: 32),
            decoration: BoxDecoration(
              color: ColorUtils.surface,
              borderRadius: BorderRadius.circular(32),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.12),
                  blurRadius: 40,
                  offset: const Offset(0, 20),
                )
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Premium Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: ColorUtils.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(Icons.lock_person_rounded, color: ColorUtils.primary, size: 28),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close_rounded, color: ColorUtils.grey400, size: 28),
                        splashRadius: 24,
                      ),
                    ],
                  ),
                ),
                const VerticalSpace(height: 24),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      TextWidget(
                        text: 'Manager Verification',
                        fontWeight: FontWeight.w900,
                        fontSize: 24,
                        textColor: ColorUtils.textPrimary,
                      ),
                      VerticalSpace(height: 8),
                      TextWidget(
                        text: 'Enter your security code to proceed',
                        fontSize: 14,
                        textColor: ColorUtils.textSecondary,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                const VerticalSpace(height: 24),
                
                // Passcode Display with Glow
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(6, (index) {
                      bool isFilled = index < enteredPasscode.length;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                        width: 18,
                        height: 18,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isFilled ? ColorUtils.primary : ColorUtils.grey200,
                          boxShadow: isFilled ? [
                            BoxShadow(
                              color: ColorUtils.primary.withOpacity(0.4),
                              blurRadius: 10,
                              spreadRadius: 2,
                            )
                          ] : [],
                          border: Border.all(
                            color: isFilled ? ColorUtils.primary : ColorUtils.grey300,
                            width: 2,
                          ),
                        ),
                      );
                    }),
                  ),
                ),
                const VerticalSpace(height: 32),

                // Modern Numpad Layout
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 48),
                  child: GridView.count(
                    shrinkWrap: true,
                    crossAxisCount: 3,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 20,
                    childAspectRatio: 1.5,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      ...['1', '2', '3', '4', '5', '6', '7', '8', '9'].map((digit) {
                        return _buildNumpadButton(digit, () => onKeyPress(digit));
                      }),
                      _buildNumpadActionButton(Icons.backspace_rounded, () => onKeyPress('clear'), color: ColorUtils.error),
                      _buildNumpadButton('0', () => onKeyPress('0')),
                      _buildNumpadActionButton(Icons.check_circle_rounded, () => onKeyPress('check'), color: ColorUtils.success),
                    ],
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

/// 2. Discount Selection Input Form Dialog - Premium Redesign
void _showDiscountSectionDialog(BuildContext context) {
  bool isPercentageSelected = true;
  String enteredAmount = "";

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) => Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
      child: StatefulBuilder(
        builder: (context, setLocalState) {
          void onKeyPress(String value) {
            setLocalState(() {
              if (value == 'clear') {
                if (enteredAmount.isNotEmpty) {
                  enteredAmount = enteredAmount.substring(0, enteredAmount.length - 1);
                }
              } else {
                if (value == '.' && enteredAmount.contains('.')) return;
                if (enteredAmount.length > 8) return;
                enteredAmount += value;
              }
            });
          }

          return Container(
            width: 480,
            decoration: BoxDecoration(
              color: ColorUtils.surface,
              borderRadius: BorderRadius.circular(32),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.12),
                  blurRadius: 40,
                  offset: const Offset(0, 20),
                )
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Premium Header
                Padding(
                  padding: const EdgeInsets.fromLTRB(32, 32, 32, 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextWidget(
                            text: 'Apply Discount',
                            fontWeight: FontWeight.w900,
                            fontSize: 24,
                            textColor: ColorUtils.textPrimary,
                          ),
                          VerticalSpace(height: 4),
                          TextWidget(
                            text: 'Choose a discount strategy',
                            fontSize: 14,
                            textColor: ColorUtils.textSecondary,
                          ),
                        ],
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close_rounded, color: ColorUtils.grey400, size: 28),
                        splashRadius: 24,
                      )
                    ],
                  ),
                ),
                
                Flexible(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(32, 0, 32, 24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const VerticalSpace(height: 8),
                        // Segmented Control Style Strategy Selector
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: ColorUtils.grey100,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              _buildSegmentedTab(
                                label: 'Percentage',
                                isSelected: isPercentageSelected,
                                onTap: () => setLocalState(() => isPercentageSelected = true),
                              ),
                              _buildSegmentedTab(
                                label: 'Flat Amount',
                                isSelected: !isPercentageSelected,
                                onTap: () => setLocalState(() => isPercentageSelected = false),
                              ),
                            ],
                          ),
                        ),
                        const VerticalSpace(height: 20),

                        // Input Display Area
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [ColorUtils.primary.withOpacity(0.05), ColorUtils.primary.withOpacity(0.02)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: ColorUtils.primary.withOpacity(0.1), width: 1.5),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              TextWidget(
                                text: isPercentageSelected ? 'Discount Rate' : 'Discount Value',
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                textColor: ColorUtils.primary.withOpacity(0.8),
                                letterSpacing: 1.2,
                              ),
                              const VerticalSpace(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  if (!isPercentageSelected)
                                    const TextWidget(
                                      text: '\$ ',
                                      fontWeight: FontWeight.w900,
                                      fontSize: 28,
                                      textColor: ColorUtils.primary,
                                    ),
                                  TextWidget(
                                    text: enteredAmount.isEmpty ? '0.00' : enteredAmount,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 40,
                                    textColor: ColorUtils.primary,
                                  ),
                                  if (isPercentageSelected)
                                    const TextWidget(
                                      text: ' %',
                                      fontWeight: FontWeight.w900,
                                      fontSize: 28,
                                      textColor: ColorUtils.primary,
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const VerticalSpace(height: 24),

                        // Refined Numpad
                        GridView.count(
                          shrinkWrap: true,
                          crossAxisCount: 3,
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          childAspectRatio: 1.8,
                          physics: const NeverScrollableScrollPhysics(),
                          children: [
                            ...['1', '2', '3', '4', '5', '6', '7', '8', '9'].map((digit) {
                              return _buildNumpadButton(digit, () => onKeyPress(digit));
                            }),
                            _buildNumpadButton('.', () => onKeyPress('.')),
                            _buildNumpadButton('0', () => onKeyPress('0')),
                            _buildNumpadActionButton(Icons.backspace_rounded, () => onKeyPress('clear'), color: ColorUtils.error),
                          ],
                        ),
                        const VerticalSpace(height: 24),

                        // High-Performance Apply Button
                        InkWell(
                          onTap: () {
                            double val = double.tryParse(enteredAmount) ?? 0.0;
                            Provider.of<CartAllItemsTotalPriceController>(context, listen: false)
                                .setDiscount(val, isPercentageSelected);
                            Navigator.pop(context);
                          },
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            width: double.infinity,
                            height: 56,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [ColorUtils.primary, Color(0xFF818CF8)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: ColorUtils.primary.withOpacity(0.3),
                                  blurRadius: 16,
                                  offset: const Offset(0, 8),
                                )
                              ],
                            ),
                            alignment: Alignment.center,
                            child: const TextWidget(
                              text: 'Confirm Discount',
                              fontWeight: FontWeight.w800,
                              fontSize: 18,
                              textColor: Colors.white,
                            ),
                          ),
                        )
                      ],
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

/// Helper Component: Segmented Control Tab
Widget _buildSegmentedTab({required String label, required bool isSelected, required VoidCallback onTap}) {
  return Expanded(
    child: GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? ColorUtils.surface : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          boxShadow: isSelected ? [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            )
          ] : [],
        ),
        alignment: Alignment.center,
        child: TextWidget(
          text: label,
          fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
          fontSize: 14,
          textColor: isSelected ? ColorUtils.primary : ColorUtils.textSecondary,
        ),
      ),
    ),
  );
}

/// Helper Component: Modern Numpad Digit Key
Widget _buildNumpadButton(String text, VoidCallback onTap) {
  return Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Ink(
        decoration: BoxDecoration(
          color: ColorUtils.grey50,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: ColorUtils.grey100, width: 1.5),
        ),
        child: Center(
          child: TextWidget(
            text: text,
            fontWeight: FontWeight.w800,
            fontSize: 24,
            textColor: ColorUtils.textPrimary,
          ),
        ),
      ),
    ),
  );
}

/// Helper Component: Modern Numpad Action Key
Widget _buildNumpadActionButton(IconData icon, VoidCallback onTap, {required Color color}) {
  return Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Ink(
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.15), width: 1.5),
        ),
        child: Center(
          child: Icon(icon, color: color, size: 28),
        ),
      ),
    ),
  );
}
