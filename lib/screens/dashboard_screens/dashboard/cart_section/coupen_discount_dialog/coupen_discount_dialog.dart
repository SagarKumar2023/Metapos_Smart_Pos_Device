import 'package:flutter/material.dart';
import 'package:metapos_mini/screens/controller/cart_all_Items_total_price_controller.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/error_dialog.dart';
import 'package:metapos_mini/widgets/text_widget.dart';
import 'package:provider/provider.dart';

/// Displays the redesigned standalone Coupon Discount Section Dialog with modern and premium UI/UX
void showAddCouponDialog(BuildContext context, double totalAmount) {
  // Local state tracker for chosen coupons
  Map<String, dynamic>? selectedCouponData;

  // Mock coupon structural source list
  final List<Map<String, dynamic>> couponsList = [
    {
      'code': 'OFF10',
      'desc': 'Get 10% off on your entire order',
      'type': 'percentage',
      'value': 10.0
    },
    {
      'code': 'FIXED20',
      'desc': 'Get Flat \$20 off on your order',
      'type': 'amount',
      'value': 20.0
    },
    {
      'code': 'CouponOFF',
      'desc': 'Limited time promotional offer',
      'type': 'percentage',
      'value': 15.0
    },
  ];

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
            width: 550,
            constraints: const BoxConstraints(maxWidth: 600),
            decoration: BoxDecoration(
              color: ColorUtils.surface,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 30,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 1. Premium Header Section
                Padding(
                  padding: const EdgeInsets.fromLTRB(32, 32, 24, 16),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: ColorUtils.primaryLight,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(
                          Icons.local_offer_rounded,
                          color: ColorUtils.primary,
                          size: 26,
                        ),
                      ),
                      const HorizontalSpace(width: 16),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextWidget(
                              text: 'Coupon Discount',
                              fontWeight: FontWeight.w900,
                              fontSize: 24,
                              textColor: ColorUtils.textPrimary,
                            ),
                            VerticalSpace(height: 4),
                            TextWidget(
                              text: 'Choose a coupon to save on your order',
                              fontSize: 13,
                              textColor: ColorUtils.textSecondary,
                            ),
                          ],
                        ),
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
                const VerticalSpace(height: 24),

                // 2. Interactive Coupon Selection Cards
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Column(
                    children: couponsList.map((coupon) {
                      bool isCurrent = selectedCouponData?['code'] == coupon['code'];

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: InkWell(
                          onTap: () {
                            setLocalState(() {
                              selectedCouponData = coupon;
                            });
                          },
                          borderRadius: BorderRadius.circular(20),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                            decoration: BoxDecoration(
                              color: isCurrent ? ColorUtils.primary.withOpacity(0.04) : ColorUtils.background,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: isCurrent ? ColorUtils.primary : ColorUtils.grey200,
                                width: isCurrent ? 2 : 1,
                              ),
                              boxShadow: isCurrent ? [
                                BoxShadow(
                                  color: ColorUtils.primary.withOpacity(0.1),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                )
                              ] : [],
                            ),
                            child: Row(
                              children: [
                                // Modern Selection Circle
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  width: 26,
                                  height: 26,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: isCurrent ? ColorUtils.primary : ColorUtils.grey300,
                                      width: 2,
                                    ),
                                    color: isCurrent ? ColorUtils.primary : Colors.transparent,
                                  ),
                                  child: isCurrent
                                      ? const Icon(Icons.check, size: 16, color: Colors.white)
                                      : null,
                                ),
                                const HorizontalSpace(width: 20),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                       TextWidget(
                                        text: coupon['code']!,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w800,
                                        textColor: ColorUtils.textPrimary,
                                      ),
                                      // TextWidget(
                                      //   text: coupon['code']!,
                                      //   style: TextStyle(
                                      //     fontWeight: FontWeight.w900,
                                      //     fontSize: 17,
                                      //     letterSpacing: 1.1,
                                      //     color: isCurrent ? ColorUtils.primary : ColorUtils.textPrimary,
                                      //   ),
                                      // ),
                                      if (coupon['desc']!.isNotEmpty) ...[
                                        const VerticalSpace(height: 6),
                                        TextWidget(
                                          text: coupon['desc']!,
                                          fontSize: 12,
                                          textColor: ColorUtils.textSecondary,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ]
                                    ],
                                  ),
                                ),
                                Icon(
                                  Icons.confirmation_num_rounded,
                                  color: isCurrent ? ColorUtils.primary.withOpacity(0.2) : ColorUtils.grey200,
                                  size: 40,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                const VerticalSpace(height: 32),

                // 3. Central Apply Action Trigger
                Padding(
                  padding: const EdgeInsets.fromLTRB(32, 0, 32, 32),
                  child: SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: () {
                        if (selectedCouponData == null) {
                          // Display ErrorDialog fallback alert if unselected
                          showDialog(
                            context: context,
                            builder: (context) => const ErrorDialog(
                              alertName: "Coupon Required",
                              alertMessage: "Please select an active coupon code to proceed with the discount.",
                            ),
                          );
                        } else {
                          // Apply the coupon to the controller
                          final controller = Provider.of<CartAllItemsTotalPriceController>(context, listen: false);
                          controller.setCoupon(
                            selectedCouponData!['code'],
                            selectedCouponData!['value'],
                            selectedCouponData!['type'] == 'percentage',
                          );

                          // Close dialog smoothly
                          Navigator.pop(context);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorUtils.primary,
                        foregroundColor: Colors.white,
                        elevation: 8,
                        shadowColor: ColorUtils.primary.withOpacity(0.4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      child: const TextWidget(
                        text: 'Apply Coupon',
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        textColor: Colors.white,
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
