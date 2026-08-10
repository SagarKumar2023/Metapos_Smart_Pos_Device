import 'package:flutter/material.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/add_customer/add_new_customer/business_field/Business_field.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/add_customer/add_new_customer/business_field/business_field_model_for_addCustomer/business_field_model.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/add_customer/add_new_customer/individual_fields/individual_fields.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/add_customer/add_new_customer/individual_fields/individual_fields_model_for_addCustomer/individual_field_model.dart';
import 'package:metapos_mini/utils/Hive_utils/HiveBoxes.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/screen_size.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/error_dialog.dart';
import 'package:metapos_mini/widgets/text_widget.dart';

class AddAndEditNewCustomerDialog extends StatefulWidget {
  final bool isEditMode;
  final bool isIndividual;
  final IndividualFieldModel? individualModel;
  final BusinessFieldModel? businessModel;

  const AddAndEditNewCustomerDialog({
    super.key,
    this.isEditMode = false,
    required this.isIndividual,
    this.individualModel,
    this.businessModel,
  });

  @override
  State<AddAndEditNewCustomerDialog> createState() => _AddAndEditNewCustomerDialogState();
}

class _AddAndEditNewCustomerDialogState extends State<AddAndEditNewCustomerDialog> {
  // Text Controllers (Shared & Distinct Layout Keys)
  final TextEditingController _nameControllerIDF = TextEditingController();
  final TextEditingController _phoneControllerIDF = TextEditingController();
  final TextEditingController _emailControllerIDF = TextEditingController();
  final TextEditingController _addressControllerIDF = TextEditingController();
  final TextEditingController _discountControllerIDF = TextEditingController();

  // Distinct Business Domain Controllers
  final TextEditingController _companyNameController = TextEditingController();
  final TextEditingController _gstinController = TextEditingController();

  final TextEditingController nameControllerBF = TextEditingController();
  final TextEditingController phoneControllerBF = TextEditingController();
  final TextEditingController emailControllerBF = TextEditingController();
  final TextEditingController cityControllerBF = TextEditingController();
  final TextEditingController stateControllerBF = TextEditingController();
  final TextEditingController pincodeControllerBF = TextEditingController();
  final TextEditingController altPhoneControllerBF = TextEditingController();
  final TextEditingController addressControllerBF = TextEditingController();
  final TextEditingController businessNameControllerBF = TextEditingController();
  final TextEditingController tradingNameControllerBF = TextEditingController();
  final TextEditingController businessPhoneControllerBF = TextEditingController();
  final TextEditingController businessCityControllerBF = TextEditingController();
  final TextEditingController discountControllerBF = TextEditingController();

  final TextEditingController businessEmailController = TextEditingController();
  final TextEditingController businessStateController = TextEditingController();
  final TextEditingController businessAbnController = TextEditingController();
  final TextEditingController businessPincodeController = TextEditingController();
  final TextEditingController creditLimitController = TextEditingController();
  final TextEditingController discountController = TextEditingController();

  // 3. Delivery Section Controllers
  final TextEditingController deliveryPersonNameController = TextEditingController();
  final TextEditingController deliveryPositionController = TextEditingController();
  final TextEditingController deliveryPhoneController = TextEditingController();
  final TextEditingController deliveryCityController = TextEditingController();
  final TextEditingController deliveryStateController = TextEditingController();
  final TextEditingController deliveryPincodeController = TextEditingController();
  final TextEditingController deliveryAddressController = TextEditingController();

  // 4. Reference Section Controllers
  final TextEditingController referenceNameController = TextEditingController();
  final TextEditingController referencePhoneController = TextEditingController();
  final TextEditingController referenceAddressController = TextEditingController();

  // State parameter toggles
  late bool isIndividual;
  String? finalSelectedDiscountTypeIF;
  String? finalSelectedDiscountTypeBF;

  @override
  void initState() {
    super.initState();
    // Setting initial segment routing tab configuration
    isIndividual = widget.isIndividual;

    // Populating existing historical schema states when active edit triggers
    if (widget.isEditMode) {
      if (isIndividual && widget.individualModel != null) {
        final data = widget.individualModel!;
        _nameControllerIDF.text = data.name;
        _phoneControllerIDF.text = data.phone;
        _emailControllerIDF.text = data.email;
        _addressControllerIDF.text = data.address;
      } else if (!isIndividual && widget.businessModel != null) {
        final data = widget.businessModel!;
        nameControllerBF.text = data.name;
        phoneControllerBF.text = data.phone;
        emailControllerBF.text = data.email;
        cityControllerBF.text = data.city;
        stateControllerBF.text = data.state;
        pincodeControllerBF.text = data.pinCode;
        altPhoneControllerBF.text = data.altPhone;
        addressControllerBF.text = data.address;

        businessNameControllerBF.text = data.businessName;
        tradingNameControllerBF.text = data.tradingName;
        businessPhoneControllerBF.text = data.businessPhone;
        businessCityControllerBF.text = data.businessCity;
        businessEmailController.text = data.businessEmail;
        businessStateController.text = data.businessState;
        businessAbnController.text = data.businessAbn;
        businessPincodeController.text = data.businessPincode;
        creditLimitController.text = data.creditLimit;
        discountControllerBF.text = data.discountValue;
        finalSelectedDiscountTypeBF = data.discountType;

        deliveryPersonNameController.text = data.deliveryPersonName;
        deliveryPositionController.text = data.deliveryPosition;
        deliveryPhoneController.text = data.deliveryPhone;
        deliveryCityController.text = data.deliveryCity;
        deliveryStateController.text = data.deliveryState;
        deliveryPincodeController.text = data.deliveryPincode;
        deliveryAddressController.text = data.deliveryAddress;

        referenceNameController.text = data.referenceName;
        referencePhoneController.text = data.referencePhone;
        referenceAddressController.text = data.referenceAddress;
      }
    }
  }

  @override
  void dispose() {
    _nameControllerIDF.dispose();
    _phoneControllerIDF.dispose();
    _emailControllerIDF.dispose();
    _addressControllerIDF.dispose();
    _discountControllerIDF.dispose();
    _companyNameController.dispose();
    _gstinController.dispose();

    nameControllerBF.dispose();
    phoneControllerBF.dispose();
    emailControllerBF.dispose();
    cityControllerBF.dispose();
    stateControllerBF.dispose();
    pincodeControllerBF.dispose();
    altPhoneControllerBF.dispose();
    addressControllerBF.dispose();
    businessNameControllerBF.dispose();
    tradingNameControllerBF.dispose();
    businessPhoneControllerBF.dispose();
    businessCityControllerBF.dispose();
    discountControllerBF.dispose();

    businessEmailController.dispose();
    businessStateController.dispose();
    businessAbnController.dispose();
    businessPincodeController.dispose();
    creditLimitController.dispose();
    discountController.dispose();

    deliveryPersonNameController.dispose();
    deliveryPositionController.dispose();
    deliveryPhoneController.dispose();
    deliveryCityController.dispose();
    deliveryStateController.dispose();
    deliveryPincodeController.dispose();
    deliveryAddressController.dispose();

    referenceNameController.dispose();
    referencePhoneController.dispose();
    referenceAddressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double dialogWidth = MediaQuery.of(context).size.width * 0.45;
    if (dialogWidth < 400) dialogWidth = 400;
    if (dialogWidth > 550) dialogWidth = 550;
    return Material(
      color: Colors.transparent,
      child: Container(
        width: isIndividual ? MediaQuery.of(context).size.width * 0.33 : MediaQuery.of(context).size.width * 0.47,
        height: screenHeight(context),
        margin: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: ColorUtils.surface,
          borderRadius: const BorderRadius.all(Radius.circular(16)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 24,
              offset: const Offset(-4, 0),
            )
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 28.0),
        child: Column(
          children: [
            // --- Header Action Bar ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidget(
                      text: widget.isEditMode ? 'Edit Customer Details' : 'Add New Customer',
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      textColor: ColorUtils.textPrimary,
                    ),
                    const VerticalSpace(height: 4),
                    TextWidget(
                      text: widget.isEditMode
                          ? 'Modify information details inside local storage layers'
                          : 'Fill in the details below to create a new customer',
                      fontWeight: FontWeight.normal,
                      fontSize: 12,
                      textColor: ColorUtils.textSecondary,
                    ),
                  ],
                ),
                IconButton(
                  onPressed: () {
                     Navigator.pop(context);
                     Navigator.pop(context);
                  },
                  icon: const Icon(Icons.close, color: ColorUtils.grey600, size: 20),
                  style: IconButton.styleFrom(
                    backgroundColor: ColorUtils.grey100,
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(8),
                  ),
                )
              ],
            ),
            const VerticalSpace(height: 24),

            // --- Sliding Segment Tabs ---
            // Disabled tab switches in EditMode to prevent transactional collision bugs
            AbsorbPointer(
              absorbing: widget.isEditMode,
              child: Container(
                width: double.infinity,
                height: 48,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: ColorUtils.grey100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Stack(
                  children: [
                    AnimatedAlign(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeOutCubic,
                      alignment: isIndividual ? Alignment.centerLeft : Alignment.centerRight,
                      child: FractionallySizedBox(
                        widthFactor: 0.5,
                        child: Container(
                          decoration: BoxDecoration(
                            color: widget.isEditMode ? ColorUtils.grey200 : ColorUtils.surface,
                            borderRadius: BorderRadius.circular(9),
                            boxShadow: [
                              BoxShadow(
                                color: ColorUtils.textPrimary.withOpacity(0.06),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => isIndividual = true),
                            behavior: HitTestBehavior.opaque,
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  AnimatedScale(
                                    scale: isIndividual ? 1.05 : 1.0,
                                    duration: const Duration(milliseconds: 200),
                                    child: Icon(
                                      isIndividual ? Icons.person_rounded : Icons.person_outline_rounded,
                                      size: 18,
                                      color: isIndividual ? ColorUtils.primary : ColorUtils.textSecondary,
                                    ),
                                  ),
                                  const HorizontalSpace(width: 8),
                                  TextWidget(
                                    text: 'Individual',
                                    fontSize: 13,
                                    fontWeight: isIndividual ? FontWeight.w600 : FontWeight.w500,
                                    textColor: isIndividual ? ColorUtils.textPrimary : ColorUtils.textSecondary,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => isIndividual = false),
                            behavior: HitTestBehavior.opaque,
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  AnimatedScale(
                                    scale: !isIndividual ? 1.05 : 1.0,
                                    duration: const Duration(milliseconds: 200),
                                    child: Icon(
                                      !isIndividual ? Icons.business_center_rounded : Icons.business_center_outlined,
                                      size: 18,
                                      color: !isIndividual ? ColorUtils.primary : ColorUtils.textSecondary,
                                    ),
                                  ),
                                  const HorizontalSpace(width: 8),
                                  TextWidget(
                                    text: 'Business',
                                    fontSize: 13,
                                    fontWeight: !isIndividual ? FontWeight.w600 : FontWeight.w500,
                                    textColor: !isIndividual ? ColorUtils.textPrimary : ColorUtils.textSecondary,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const VerticalSpace(height: 24),

            // --- Dynamic Conditional Form Switcher ---
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: isIndividual
                        ? IndividualFields(
                      nameController: _nameControllerIDF,
                      phoneController: _phoneControllerIDF,
                      emailController: _emailControllerIDF,
                      addressController: _addressControllerIDF,
                      discountController: _discountControllerIDF,
                      onDiscountTypeChanged: (String discountType) {
                        setState(() {
                          finalSelectedDiscountTypeIF = discountType;
                        });
                      },
                    ) : BusinessField(
                      nameController: nameControllerBF,
                      phoneController: phoneControllerBF,
                      emailController: emailControllerBF,
                      cityController: cityControllerBF,
                      stateController: stateControllerBF,
                      pinCodeController: pincodeControllerBF,
                      altPhoneController: altPhoneControllerBF,
                      addressController: addressControllerBF,
                      businessNameController: businessNameControllerBF,
                      tradingNameController: tradingNameControllerBF,
                      businessPhoneController: businessPhoneControllerBF,
                      businessCityController: businessCityControllerBF,
                      discountController: discountControllerBF,
                      onDiscountTypeChanged: (String discountType){
                        setState(() {
                          finalSelectedDiscountTypeBF = discountType;
                        });
                      },
                      businessAbnController: businessAbnController,
                      businessEmailController: businessEmailController,
                      businessPincodeController: businessPincodeController,
                      businessStateController: businessStateController,
                      creditLimitController: creditLimitController,
                      deliveryAddressController: deliveryAddressController,
                      deliveryCityController: deliveryCityController,
                      deliveryPersonNameController: deliveryPersonNameController,
                      deliveryPhoneController: deliveryPhoneController,
                      deliveryPincodeController: deliveryPincodeController,
                      deliveryPositionController: deliveryPositionController,
                      deliveryStateController: deliveryStateController,
                      referenceAddressController: referenceAddressController,
                      referenceNameController: referenceNameController,
                      referencePhoneController: referencePhoneController,
                    )
                ),
              ),
            ),

            // --- Adaptive Validation Button ---
            const VerticalSpace(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () async {
                  void showError(String title, String message) {
                    showDialog(
                      context: context,
                      barrierDismissible: true,
                      builder: (context) => ErrorDialog(
                        alertName: title,
                        alertMessage: message,
                      ),
                    );
                  }

                  if (isIndividual) {
                    // ==========================================
                    // 1. VALIDATE INDIVIDUAL FIELDS
                    // ==========================================
                    if (_nameControllerIDF.text.trim().isEmpty) {
                      showError("Validation Error", "Please enter customer name");
                      return;
                    }
                    if (_phoneControllerIDF.text.trim().isEmpty) {
                      showError("Validation Error", "Please enter mobile number");
                      return;
                    }

                    if (widget.isEditMode && widget.individualModel != null) {
                      // Execute structural field edits to local storage
                      await widget.individualModel!.updateIndividualDetails(
                        updatedName: _nameControllerIDF.text.trim(),
                        updatedPhone: _phoneControllerIDF.text.trim(),
                        updatedEmail: _emailControllerIDF.text.trim(),
                        updatedAddress: _addressControllerIDF.text.trim(),
                      );
                      debugPrint("Individual Customer Updated Successfully!");
                    } else {
                      // Execute fresh document injection sequence
                      final individualCustomer = IndividualFieldModel(
                        name: _nameControllerIDF.text.trim(),
                        phone: _phoneControllerIDF.text.trim(),
                        email: _emailControllerIDF.text.trim(),
                        address: _addressControllerIDF.text.trim(),
                      );

                      var individualBox = HiveBoxes.individualFieldDB();
                      await individualBox.add(individualCustomer);
                      debugPrint("Individual Customer Added Successfully!");
                    }

                  } else {
                    // ==========================================
                    // 2. VALIDATE BUSINESS FIELDS
                    // ==========================================
                    if (nameControllerBF.text.trim().isEmpty) { showError("Validation Error", "Please enter contact person name"); return; }
                    if (phoneControllerBF.text.trim().isEmpty) { showError("Validation Error", "Please enter contact mobile number"); return; }
                    if (businessNameControllerBF.text.trim().isEmpty) { showError("Validation Error", "Please enter business name"); return; }
                    if (businessPhoneControllerBF.text.trim().isEmpty) { showError("Validation Error", "Please enter business phone number"); return; }
                    if (businessCityControllerBF.text.trim().isEmpty) { showError("Validation Error", "Please enter business city"); return; }
                    if (businessStateController.text.trim().isEmpty) { showError("Validation Error", "Please enter business state"); return; }
                    if (businessPincodeController.text.trim().isEmpty) { showError("Validation Error", "Please enter business pincode"); return; }
                    if (creditLimitController.text.trim().isEmpty) { showError("Validation Error", "Please enter credit limit"); return; }
                    if (discountControllerBF.text.trim().isEmpty) { showError("Validation Error", "Please enter discount value"); return; }
                    if (addressControllerBF.text.trim().isEmpty) { showError("Validation Error", "Please enter business address"); return; }

                    if (widget.isEditMode && widget.businessModel != null) {
                      // Execute dynamic sequential column modifications inside local box
                      await widget.businessModel!.updateBusinessDetails(
                        updatedName: nameControllerBF.text.trim(),
                        updatedPhone: phoneControllerBF.text.trim(),
                        updatedEmail: emailControllerBF.text.trim(),
                        updatedCity: cityControllerBF.text.trim(),
                        updatedState: stateControllerBF.text.trim(),
                        updatedPinCode: pincodeControllerBF.text.trim(),
                        updatedAltPhone: altPhoneControllerBF.text.trim(),
                        updatedAddress: addressControllerBF.text.trim(),
                        updatedBusinessName: businessNameControllerBF.text.trim(),
                        updatedTradingName: tradingNameControllerBF.text.trim(),
                        updatedBusinessPhone: businessPhoneControllerBF.text.trim(),
                        updatedBusinessCity: businessCityControllerBF.text.trim(),
                        updatedBusinessEmail: businessEmailController.text.trim(),
                        updatedBusinessState: businessStateController.text.trim(),
                        updatedBusinessAbn: businessAbnController.text.trim(),
                        updatedBusinessPincode: businessPincodeController.text.trim(),
                        updatedCreditLimit: creditLimitController.text.trim(),
                        updatedDiscountValue: discountControllerBF.text.trim(),
                        updatedDiscountType: finalSelectedDiscountTypeBF ?? '',
                        updatedBusinessAddress: addressControllerBF.text.trim(),
                        updatedDeliveryPersonName: deliveryPersonNameController.text.trim(),
                        updatedDeliveryPosition: deliveryPositionController.text.trim(),
                        updatedDeliveryPhone: deliveryPhoneController.text.trim(),
                        updatedDeliveryCity: deliveryCityController.text.trim(),
                        updatedDeliveryState: deliveryStateController.text.trim(),
                        updatedDeliveryPincode: deliveryPincodeController.text.trim(),
                        updatedDeliveryAddress: deliveryAddressController.text.trim(),
                        updatedReferenceName: referenceNameController.text.trim(),
                        updatedReferencePhone: referencePhoneController.text.trim(),
                        updatedReferenceAddress: referenceAddressController.text.trim(),
                      );
                      debugPrint("Business Customer Updated Successfully!");
                    } else {
                      // Instantiating a Corporate structural map document
                      final businessCustomer = BusinessFieldModel(
                        name: nameControllerBF.text.trim(),
                        phone: phoneControllerBF.text.trim(),
                        email: emailControllerBF.text.trim(),
                        city: cityControllerBF.text.trim(),
                        state: stateControllerBF.text.trim(),
                        pinCode: pincodeControllerBF.text.trim(),
                        altPhone: altPhoneControllerBF.text.trim(),
                        address: addressControllerBF.text.trim(),
                        businessName: businessNameControllerBF.text.trim(),
                        tradingName: tradingNameControllerBF.text.trim(),
                        businessPhone: businessPhoneControllerBF.text.trim(),
                        businessCity: businessCityControllerBF.text.trim(),
                        businessEmail: businessEmailController.text.trim(),
                        businessState: businessStateController.text.trim(),
                        businessAbn: businessAbnController.text.trim(),
                        businessPincode: businessPincodeController.text.trim(),
                        creditLimit: creditLimitController.text.trim(),
                        discountValue: discountControllerBF.text.trim(),
                        discountType: finalSelectedDiscountTypeBF ?? '',
                        businessAddress: addressControllerBF.text.trim(),
                        deliveryPersonName: deliveryPersonNameController.text.trim(),
                        deliveryPosition: deliveryPositionController.text.trim(),
                        deliveryPhone: deliveryPhoneController.text.trim(),
                        deliveryCity: deliveryCityController.text.trim(),
                        deliveryState: deliveryStateController.text.trim(),
                        deliveryPincode: deliveryPincodeController.text.trim(),
                        deliveryAddress: deliveryAddressController.text.trim(),
                        referenceName: referenceNameController.text.trim(),
                        referencePhone: referencePhoneController.text.trim(),
                        referenceAddress: referenceAddressController.text.trim(),
                      );

                      final businessBox = await HiveBoxes.businessFieldDB();
                      await businessBox.add(businessCustomer);
                      debugPrint("Business Customer Added Successfully!");
                    }
                  }

                  // Pop the layout context safely upon transaction completion
                  if (mounted) {
                    Navigator.pop(context);
                  }
                },
                icon: Icon(widget.isEditMode ? Icons.check_rounded : Icons.add, size: 18, color: Colors.white),
                label: TextWidget(
                  text: widget.isEditMode
                      ? (isIndividual ? 'Update Individual Customer' : 'Update Business Customer')
                      : (isIndividual ? 'Add Individual Customer' : 'Add Corporate Business'),
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  textColor: Colors.white,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorUtils.primary,
                  shadowColor: Colors.transparent,
                  elevation: 0,
                  minimumSize: const Size(double.infinity, 48),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}