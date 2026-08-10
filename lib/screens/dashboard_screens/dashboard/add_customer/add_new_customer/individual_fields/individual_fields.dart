import 'package:flutter/material.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/text_widget.dart';
import 'package:metapos_mini/widgets/textfield_widget.dart';

class IndividualFields extends StatefulWidget {
  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController emailController;
  final TextEditingController addressController;
  final TextEditingController discountController;

  // Callback accepts a nullable or non-nullable string
  final Function(String discountType) onDiscountTypeChanged;

  const IndividualFields({
    super.key,
    required this.nameController,
    required this.phoneController,
    required this.emailController,
    required this.addressController,
    required this.discountController,
    required this.onDiscountTypeChanged,
  });

  @override
  State<IndividualFields> createState() => _IndividualFieldsState();
}

class _IndividualFieldsState extends State<IndividualFields> {
  // By default it is null, so NO option will be highlighted at startup
  String? activeDiscountType;

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey('IndividualFields'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // --- Name Field ---
        const Row(
          children: [
            TextWidget(text: 'Contact Name', fontSize: 13, fontWeight: FontWeight.w600, textColor: ColorUtils.textPrimary),
            HorizontalSpace(width: 4),
            TextWidget(text: '*', fontSize: 13, fontWeight: FontWeight.bold, textColor: ColorUtils.error),
          ],
        ),
        const VerticalSpace(height: 8),
        TextFieldWidget(
          controller: widget.nameController,
          borderRadius: 8,
          hintText: 'Enter customer name',
          preFixIcon: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: ColorUtils.primaryLight, borderRadius: BorderRadius.circular(6)),
            child: const Icon(Icons.person_outline_rounded, color: ColorUtils.primary, size: 18),
          ),
        ),
        const VerticalSpace(height: 18),

        // --- Mobile Number Field ---
        const Row(
          children: [
            TextWidget(text: 'Mobile Number', fontSize: 13, fontWeight: FontWeight.w600, textColor: ColorUtils.textPrimary),
            HorizontalSpace(width: 4),
            TextWidget(text: '*', fontSize: 13, fontWeight: FontWeight.bold, textColor: ColorUtils.error),
          ],
        ),
        const VerticalSpace(height: 8),
        TextFieldWidget(
          controller: widget.phoneController,
          borderRadius: 8,
          hintText: 'Enter mobile number',
          keyboardType: TextInputType.phone,
          preFixIcon: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: ColorUtils.primaryLight, borderRadius: BorderRadius.circular(6)),
            child: const Icon(Icons.phone_outlined, color: ColorUtils.primary, size: 18),
          ),
        ),
        const VerticalSpace(height: 18),

        // --- Personal Email Field ---
        const TextWidget(text: 'Personal Email', fontSize: 13, fontWeight: FontWeight.w600, textColor: ColorUtils.textPrimary),
        const VerticalSpace(height: 8),
        TextFieldWidget(
          controller: widget.emailController,
          borderRadius: 8,
          hintText: 'Enter email address',
          keyboardType: TextInputType.emailAddress,
          preFixIcon: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: ColorUtils.primaryLight, borderRadius: BorderRadius.circular(6)),
            child: const Icon(Icons.mail_outline_rounded, color: ColorUtils.primary, size: 18),
          ),
        ),
        const VerticalSpace(height: 18),

        // --- Delivery Address Field ---
        const TextWidget(text: 'Delivery Address', fontSize: 13, fontWeight: FontWeight.w600, textColor: ColorUtils.textPrimary),
        const VerticalSpace(height: 8),
        TextFieldWidget(
          controller: widget.addressController,
          borderRadius: 8,
          hintText: 'Enter address',
          preFixIcon: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: ColorUtils.primaryLight, borderRadius: BorderRadius.circular(6)),
            child: const Icon(Icons.location_on_outlined, color: ColorUtils.primary, size: 18),
          ),
        ),
        const VerticalSpace(height: 18),

        // --- Discount Selection Dynamic Module ---
        _buildDiscountConfigurationSection(),
      ],
    );
  }

  Widget _buildDiscountConfigurationSection() {
    bool isPercentage = activeDiscountType == 'percentage';
    bool isFlat = activeDiscountType == 'flat';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const TextWidget(text: 'Discount Value', fontSize: 13, fontWeight: FontWeight.w600, textColor: ColorUtils.textPrimary),
        const VerticalSpace(height: 8),
        TextFieldWidget(
          controller: widget.discountController,
          borderRadius: 8,
          hintText: 'Enter discount value',
          keyboardType: TextInputType.number,
          preFixIcon: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: ColorUtils.primaryLight, borderRadius: BorderRadius.circular(6)),
            child: const Icon(Icons.local_offer_outlined, color: ColorUtils.primary, size: 18),
          ),
        ),
        const VerticalSpace(height: 16),
        Row(
          children: [
            // --- Percentage Card ---
            Expanded(
              child: InkWell(
                onTap: () {
                  setState(() => activeDiscountType = 'percentage');
                  widget.onDiscountTypeChanged('percentage');
                },
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  decoration: BoxDecoration(
                    color: isPercentage ? ColorUtils.primaryLight : ColorUtils.surface,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: isPercentage ? ColorUtils.primary : ColorUtils.border),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: isPercentage ? ColorUtils.primary : ColorUtils.grey100,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: TextWidget(
                          text: '%',
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          textColor: isPercentage ? Colors.white : ColorUtils.grey600,
                        ),
                      ),
                      const HorizontalSpace(width: 10),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextWidget(text: 'Percentage', fontSize: 13, fontWeight: FontWeight.bold, textColor: ColorUtils.textPrimary),
                            TextWidget(text: 'In %', fontSize: 11, textColor: ColorUtils.textSecondary),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
            const HorizontalSpace(width: 12),
            // --- Flat Card ---
            Expanded(
              child: InkWell(
                onTap: () {
                  setState(() => activeDiscountType = 'flat');
                  widget.onDiscountTypeChanged('flat');
                },
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  decoration: BoxDecoration(
                    color: isFlat ? ColorUtils.primaryLight : ColorUtils.surface,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: isFlat ? ColorUtils.primary : ColorUtils.border),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: isFlat ? ColorUtils.primary : ColorUtils.grey100,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: TextWidget(
                          text: '₹',
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          textColor: isFlat ? Colors.white : ColorUtils.grey600,
                        ),
                      ),
                      const HorizontalSpace(width: 10),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextWidget(text: 'Flat', fontSize: 13, fontWeight: FontWeight.bold, textColor: ColorUtils.textPrimary),
                            TextWidget(text: 'Fixed', fontSize: 11, textColor: ColorUtils.textSecondary),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        const VerticalSpace(height: 24),
      ],
    );
  }
}