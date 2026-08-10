import 'package:flutter/material.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/text_widget.dart';
import 'package:metapos_mini/widgets/textfield_widget.dart';

class BusinessField extends StatefulWidget {
  // 1. Customer Information Controllers
  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController emailController;
  final TextEditingController cityController;
  final TextEditingController stateController;
  final TextEditingController pinCodeController;
  final TextEditingController altPhoneController;
  final TextEditingController addressController;

  // 2. Business Section Controllers
  final TextEditingController businessNameController;
  final TextEditingController tradingNameController;
  final TextEditingController businessPhoneController;
  final TextEditingController businessCityController;
  final TextEditingController businessEmailController;
  final TextEditingController businessStateController;
  final TextEditingController businessAbnController;
  final TextEditingController businessPincodeController;
  final TextEditingController creditLimitController;
  final TextEditingController discountController;

  // 3. Delivery Section Controllers
  final TextEditingController deliveryPersonNameController;
  final TextEditingController deliveryPositionController;
  final TextEditingController deliveryPhoneController;
  final TextEditingController deliveryCityController;
  final TextEditingController deliveryStateController;
  final TextEditingController deliveryPincodeController;
  final TextEditingController deliveryAddressController;

  // 4. Reference Section Controllers
  final TextEditingController referenceNameController;
  final TextEditingController referencePhoneController;
  final TextEditingController referenceAddressController;

  // Callback to bubble up discount type selection back to parent ('percentage' or 'flat')
  final Function(String discountType) onDiscountTypeChanged;

  const BusinessField({
    super.key,
    required this.nameController,
    required this.phoneController,
    required this.emailController,
    required this.cityController,
    required this.stateController,
    required this.pinCodeController,
    required this.altPhoneController,
    required this.addressController,
    required this.businessNameController,
    required this.tradingNameController,
    required this.businessPhoneController,
    required this.businessCityController,
    required this.businessEmailController,
    required this.businessStateController,
    required this.businessAbnController,
    required this.businessPincodeController,
    required this.creditLimitController,
    required this.discountController,
    required this.deliveryPersonNameController,
    required this.deliveryPositionController,
    required this.deliveryPhoneController,
    required this.deliveryCityController,
    required this.deliveryStateController,
    required this.deliveryPincodeController,
    required this.deliveryAddressController,
    required this.referenceNameController,
    required this.referencePhoneController,
    required this.referenceAddressController,
    required this.onDiscountTypeChanged,
  });

  @override
  State<BusinessField> createState() => _BusinessFieldState();
}

class _BusinessFieldState extends State<BusinessField> {
  String? activeDiscountType;

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey('BusinessFields'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ==========================================
        // 1. SECTION: CUSTOMER INFORMATION
        // ==========================================
        _buildSectionHeader(Icons.assignment_ind_outlined, 'Customer Information'),
        const VerticalSpace(height: 20),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Name', isRequired: true),
                  const VerticalSpace(height: 8),
                  TextFieldWidget(
                    controller: widget.nameController,
                    borderRadius: 8,
                    hintText: 'Enter customer name',
                    preFixIcon: _buildPrefixIcon(Icons.person_outline_rounded),
                  ),
                ],
              ),
            ),
            const HorizontalSpace(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Mobile Number', isRequired: true),
                  const VerticalSpace(height: 8),
                  TextFieldWidget(
                    controller: widget.phoneController,
                    borderRadius: 8,
                    hintText: 'Enter mobile number',
                    keyboardType: TextInputType.phone,
                    preFixIcon: _buildPrefixIcon(Icons.phone_outlined),
                  ),
                ],
              ),
            ),
          ],
        ),
        const VerticalSpace(height: 18),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Email'),
                  const VerticalSpace(height: 8),
                  TextFieldWidget(
                    controller: widget.emailController,
                    borderRadius: 8,
                    hintText: 'Enter email address',
                    keyboardType: TextInputType.emailAddress,
                    preFixIcon: _buildPrefixIcon(Icons.mail_outline_rounded),
                  ),
                ],
              ),
            ),
            const HorizontalSpace(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('City'),
                  const VerticalSpace(height: 8),
                  TextFieldWidget(
                    controller: widget.cityController,
                    borderRadius: 8,
                    hintText: 'Enter city name',
                    preFixIcon: _buildPrefixIcon(Icons.location_city_outlined),
                  ),
                ],
              ),
            ),
          ],
        ),
        const VerticalSpace(height: 18),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('State'),
                  const VerticalSpace(height: 8),
                  TextFieldWidget(
                    controller: widget.stateController,
                    borderRadius: 8,
                    hintText: 'Enter state',
                    preFixIcon: _buildPrefixIcon(Icons.map_outlined),
                  ),
                ],
              ),
            ),
            const HorizontalSpace(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Pincode'),
                  const VerticalSpace(height: 8),
                  TextFieldWidget(
                    controller: widget.pinCodeController,
                    borderRadius: 8,
                    hintText: 'Enter pincode',
                    keyboardType: TextInputType.number,
                    preFixIcon: _buildPrefixIcon(Icons.pin_drop_outlined),
                  ),
                ],
              ),
            ),
            const HorizontalSpace(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Alternate Mobile'),
                  const VerticalSpace(height: 8),
                  TextFieldWidget(
                    controller: widget.altPhoneController,
                    borderRadius: 8,
                    hintText: 'Enter Mobile',
                    keyboardType: TextInputType.phone,
                    preFixIcon: _buildPrefixIcon(Icons.phone_iphone_outlined),
                  ),
                ],
              ),
            ),
          ],
        ),
        const VerticalSpace(height: 18),

        _buildLabel('Address'),
        const VerticalSpace(height: 8),
        SizedBox(
          height: 100,
          child: TextFieldWidget(
            controller: widget.addressController,
            borderRadius: 8,
            maxLines: 4,
            hintText: 'Enter customer address',
            preFixIcon: Container(
              margin: const EdgeInsets.only(top: 2),
              alignment: Alignment.topCenter,
              width: 40,
              child: _buildPrefixIcon(Icons.location_on_outlined),
            ),
          ),
        ),
        const VerticalSpace(height: 28),

        // ==========================================
        // 2. SECTION: BUSINESS & CREDIT INFORMATION
        // ==========================================
        _buildSectionHeader(Icons.business_center_outlined, 'Business & Credit Information'),
        const VerticalSpace(height: 20),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Business Name'),
                  const VerticalSpace(height: 8),
                  TextFieldWidget(
                    controller: widget.businessNameController,
                    borderRadius: 8,
                    hintText: 'Enter business name',
                    preFixIcon: _buildPrefixIcon(Icons.corporate_fare_outlined),
                  ),
                ],
              ),
            ),
            const HorizontalSpace(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Trading Name'),
                  const VerticalSpace(height: 8),
                  TextFieldWidget(
                    controller: widget.tradingNameController,
                    borderRadius: 8,
                    hintText: 'Enter trading name',
                    preFixIcon: _buildPrefixIcon(Icons.sell_outlined),
                  ),
                ],
              ),
            ),
          ],
        ),
        const VerticalSpace(height: 18),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Business Phone'),
                  const VerticalSpace(height: 8),
                  TextFieldWidget(
                    controller: widget.businessPhoneController,
                    borderRadius: 8,
                    hintText: 'Enter phone number',
                    keyboardType: TextInputType.phone,
                    preFixIcon: _buildPrefixIcon(Icons.phone_in_talk_outlined),
                  ),
                ],
              ),
            ),
            const HorizontalSpace(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('City'),
                  const VerticalSpace(height: 8),
                  TextFieldWidget(
                    controller: widget.businessCityController,
                    borderRadius: 8,
                    hintText: 'Enter city',
                    preFixIcon: _buildPrefixIcon(Icons.location_city_outlined),
                  ),
                ],
              ),
            ),
          ],
        ),
        const VerticalSpace(height: 18),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Business Email'),
                  const VerticalSpace(height: 8),
                  TextFieldWidget(
                    controller: widget.businessEmailController,
                    borderRadius: 8,
                    hintText: 'Enter Email',
                    keyboardType: TextInputType.emailAddress,
                    preFixIcon: _buildPrefixIcon(Icons.alternate_email_outlined),
                  ),
                ],
              ),
            ),
            const HorizontalSpace(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('State'),
                  const VerticalSpace(height: 8),
                  TextFieldWidget(
                    controller: widget.businessStateController,
                    borderRadius: 8,
                    hintText: 'Enter State',
                    preFixIcon: _buildPrefixIcon(Icons.map_outlined),
                  ),
                ],
              ),
            ),
          ],
        ),
        const VerticalSpace(height: 18),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Business ABN'),
                  const VerticalSpace(height: 8),
                  TextFieldWidget(
                    controller: widget.businessAbnController,
                    borderRadius: 8,
                    hintText: 'Enter Business ABN',
                    preFixIcon: _buildPrefixIcon(Icons.gavel_outlined),
                  ),
                ],
              ),
            ),
            const HorizontalSpace(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Business Pincode'),
                  const VerticalSpace(height: 8),
                  TextFieldWidget(
                    controller: widget.businessPincodeController,
                    borderRadius: 8,
                    hintText: 'Enter Pincode',
                    keyboardType: TextInputType.number,
                    preFixIcon: _buildPrefixIcon(Icons.pin_drop_outlined),
                  ),
                ],
              ),
            ),
          ],
        ),
        const VerticalSpace(height: 18),

        _buildLabel('Credit Limit'),
        const VerticalSpace(height: 8),
        TextFieldWidget(
          controller: widget.creditLimitController,
          borderRadius: 8,
          hintText: 'Enter Credit Limit',
          keyboardType: TextInputType.number,
          preFixIcon: _buildPrefixIcon(Icons.credit_card_outlined),
        ),
        const VerticalSpace(height: 18),

        _buildLabel('Discount Value'),
        const VerticalSpace(height: 8),
        TextFieldWidget(
          controller: widget.discountController,
          borderRadius: 8,
          hintText: 'Enter Discount Value',
          keyboardType: TextInputType.number,
          preFixIcon: _buildPrefixIcon(Icons.local_offer_outlined),
        ),
        const VerticalSpace(height: 18),

        _buildDiscountConfigurationSection(),
        const VerticalSpace(height: 18),

        _buildLabel('Business Address'),
        const VerticalSpace(height: 8),
        SizedBox(
          height: 100,
          child: TextFieldWidget(
            controller: widget.addressController, // Keeping as your base address mapping
            borderRadius: 8,
            maxLines: 4,
            hintText: 'Enter Business address',
            preFixIcon: Container(
              margin: const EdgeInsets.only(top: 2),
              alignment: Alignment.topCenter,
              width: 40,
              child: _buildPrefixIcon(Icons.location_on_outlined),
            ),
          ),
        ),
        const VerticalSpace(height: 28),

        // ==========================================
        // 3. SECTION: DELIVERY DETAILS
        // ==========================================
        _buildSectionHeader(Icons.delivery_dining, 'Delivery Details'),
        const VerticalSpace(height: 20),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Person Name'),
                  const VerticalSpace(height: 8),
                  TextFieldWidget(
                    controller: widget.deliveryPersonNameController,
                    borderRadius: 8,
                    hintText: 'Enter Person name',
                    preFixIcon: _buildPrefixIcon(Icons.person_outline),
                  ),
                ],
              ),
            ),
            const HorizontalSpace(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Person Position'),
                  const VerticalSpace(height: 8),
                  TextFieldWidget(
                    controller: widget.deliveryPositionController,
                    borderRadius: 8,
                    hintText: 'Enter Person Position',
                    preFixIcon: _buildPrefixIcon(Icons.work_outline),
                  ),
                ],
              ),
            ),
          ],
        ),
        const VerticalSpace(height: 18),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Person Phone'),
                  const VerticalSpace(height: 8),
                  TextFieldWidget(
                    controller: widget.deliveryPhoneController,
                    borderRadius: 8,
                    hintText: 'Enter phone Number',
                    keyboardType: TextInputType.phone,
                    preFixIcon: _buildPrefixIcon(Icons.phone_outlined),
                  ),
                ],
              ),
            ),
            const HorizontalSpace(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('City'),
                  const VerticalSpace(height: 8),
                  TextFieldWidget(
                    controller: widget.deliveryCityController,
                    borderRadius: 8,
                    hintText: 'Enter city',
                    preFixIcon: _buildPrefixIcon(Icons.location_city_outlined),
                  ),
                ],
              ),
            ),
          ],
        ),
        const VerticalSpace(height: 18),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('State'),
                  const VerticalSpace(height: 8),
                  TextFieldWidget(
                    controller: widget.deliveryStateController,
                    borderRadius: 8,
                    hintText: 'Enter State',
                    preFixIcon: _buildPrefixIcon(Icons.map_outlined),
                  ),
                ],
              ),
            ),
            const HorizontalSpace(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Pincode'),
                  const VerticalSpace(height: 8),
                  TextFieldWidget(
                    controller: widget.deliveryPincodeController,
                    borderRadius: 8,
                    hintText: 'Enter Pincode',
                    keyboardType: TextInputType.number,
                    preFixIcon: _buildPrefixIcon(Icons.pin_drop_outlined),
                  ),
                ],
              ),
            ),
          ],
        ),
        const VerticalSpace(height: 18),

        _buildLabel('Delivery Address'),
        const VerticalSpace(height: 8),
        SizedBox(
          height: 100,
          child: TextFieldWidget(
            controller: widget.deliveryAddressController,
            borderRadius: 8,
            maxLines: 4,
            hintText: 'Enter Delivery address',
            preFixIcon: Container(
              margin: const EdgeInsets.only(top: 2),
              alignment: Alignment.topCenter,
              width: 40,
              child: _buildPrefixIcon(Icons.location_on_outlined),
            ),
          ),
        ),
        const VerticalSpace(height: 28),

        // ==========================================
        // 4. SECTION: REFERENCES
        // ==========================================
        _buildSectionHeader(Icons.people_outline, 'References'),
        const VerticalSpace(height: 20),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Reference Name'),
                  const VerticalSpace(height: 8),
                  TextFieldWidget(
                    controller: widget.referenceNameController,
                    borderRadius: 8,
                    hintText: 'Enter Reference Name',
                    preFixIcon: _buildPrefixIcon(Icons.person_pin_outlined),
                  ),
                ],
              ),
            ),
            const HorizontalSpace(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Phone'),
                  const VerticalSpace(height: 8),
                  TextFieldWidget(
                    controller: widget.referencePhoneController,
                    borderRadius: 8,
                    hintText: 'Enter Phone Number',
                    keyboardType: TextInputType.phone,
                    preFixIcon: _buildPrefixIcon(Icons.phone_outlined),
                  ),
                ],
              ),
            ),
          ],
        ),
        const VerticalSpace(height: 18),

        _buildLabel('Reference Address'),
        const VerticalSpace(height: 8),
        SizedBox(
          height: 100,
          child: TextFieldWidget(
            controller: widget.referenceAddressController,
            borderRadius: 8,
            maxLines: 4,
            hintText: 'Enter Reference address',
            preFixIcon: Container(
              margin: const EdgeInsets.only(top: 2),
              alignment: Alignment.topCenter,
              width: 40,
              child: _buildPrefixIcon(Icons.location_on_outlined),
            ),
          ),
        ),
        const VerticalSpace(height: 20),
      ],
    );
  }

  Widget _buildDiscountConfigurationSection() {
    bool isPercentage = activeDiscountType == 'percentage';
    bool isFlat = activeDiscountType == 'flat';

    return Row(
      children: [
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
                        TextWidget(text: 'Discount in percentage', fontSize: 11, textColor: ColorUtils.textSecondary),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
        const HorizontalSpace(width: 12),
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
                        TextWidget(text: 'Fixed amount discount', fontSize: 11, textColor: ColorUtils.textSecondary),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(IconData icon, String title) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: ColorUtils.primaryLight,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(icon, color: ColorUtils.primary, size: 18),
        ),
        const HorizontalSpace(width: 8),
        TextWidget(
          text: title,
          fontSize: 14,
          fontWeight: FontWeight.bold,
          textColor: ColorUtils.textPrimary,
        ),
        const HorizontalSpace(width: 8),
        const Expanded(child: Divider(color: ColorUtils.border, thickness: 1)),
      ],
    );
  }

  Widget _buildLabel(String labelText, {bool isRequired = false}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextWidget(
          text: labelText,
          fontSize: 13,
          fontWeight: FontWeight.w600,
          textColor: ColorUtils.textPrimary,
        ),
        if (isRequired) ...[
          const HorizontalSpace(width: 4),
          const TextWidget(
            text: '*',
            fontSize: 13,
            fontWeight: FontWeight.bold,
            textColor: ColorUtils.error,
          ),
        ]
      ],
    );
  }

  Widget _buildPrefixIcon(IconData icon) {
    return Container(
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: ColorUtils.primaryLight,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Icon(icon, color: ColorUtils.primary, size: 18),
    );
  }
}