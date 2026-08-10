import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/add_customer/add_new_customer/add_and_edit_new_customer.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/add_customer/add_new_customer/business_field/business_field_model_for_addCustomer/business_field_model.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/add_customer/add_new_customer/individual_fields/individual_fields_model_for_addCustomer/individual_field_model.dart';
import 'package:metapos_mini/utils/Hive_utils/HiveBoxes.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/dashboard_working_controller.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/text_widget.dart';
import 'package:metapos_mini/widgets/textfield_widget.dart';
import 'package:provider/provider.dart';
import 'package:metapos_mini/screens/controller/hold_customer_details_before_pay_now_controller.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/add_customer/add_new_customer/business_field/business_field_model_for_selectedCustomer/business_field_model_for_selectedCustomer.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/add_customer/add_new_customer/individual_fields/individual_fields_model_for_selectedCustomer/individual_fields_model_for_selectedCustomer.dart';

class AddCustomer extends StatefulWidget {
  const AddCustomer({super.key});

  @override
  State<AddCustomer> createState() => _AddCustomerState();
}

class _AddCustomerState extends State<AddCustomer> {

  void _openCustomerSelectionDialog() async {
    final dashboardController = Provider.of<DashboardWorkingController>(context, listen: false);

    // Dialog execution sequence aur pop values capture pipeline
    final dynamic result = await showGeneralDialog<dynamic>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Dismiss',
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (context, animation, secondaryAnimation) {
        return const SelectCustomerDialog();
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1, 0),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
          child: child,
        );
      },
    );

    // Context dynamic checking fallback implementation
    if (result != null && result is Map<String, dynamic> && mounted) {
      final customer = result['customer'];
      final bool showHistory = result['showHistory'] ?? false;
      
      String name = '';
      if (customer is IndividualFieldsModelForSelectedCustomer) {
        name = customer.name;
      } else if (customer is BusinessFieldModelForSelectedCustomer) {
        name = customer.businessName;
      }
      
      dashboardController.setSelectedCustomerName(name);

      // Now opening the details dialog in the parent context if requested via View button
      if (showHistory) {
        _showOrdersAndBookingsDialog(context, customer);
      }
    }
  }

  void _showOrdersAndBookingsDialog(BuildContext context, dynamic customer) {
    String displayName = 'Unknown Customer';
    String customerSubtitle = 'Active Customer • Order History';

    if (customer is IndividualFieldsModelForSelectedCustomer) {
      displayName = customer.name;
      customerSubtitle = "Individual • ${customer.phone}";
    } else if (customer is BusinessFieldModelForSelectedCustomer) {
      displayName = customer.businessName;
      customerSubtitle = "Business • ${customer.phone}";
    }
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.4),
      builder: (BuildContext context) {
        bool isShowingBookings = true;

        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
          child: StatefulBuilder(
            builder: (context, setState) {
              return Container(
                width: MediaQuery.of(context).size.width * 0.75,
                constraints: const BoxConstraints(maxWidth: 900),
                decoration: BoxDecoration(
                  color: ColorUtils.background,
                  borderRadius: BorderRadius.circular(24.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // --- Premium Header ---
                    Container(
                      padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
                      decoration: const BoxDecoration(
                        color: ColorUtils.surface,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(24),
                          topRight: Radius.circular(24),
                        ),
                        border: Border(bottom: BorderSide(color: ColorUtils.border, width: 0.5)),
                      ),
                      child: Row(
                        children: [
                          Container(
                            height: 52,
                            width: 52,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [ColorUtils.primary, ColorUtils.primary.withOpacity(0.7)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: ColorUtils.primary.withOpacity(0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                )
                              ],
                            ),
                            child: const Icon(Icons.person_rounded, color: Colors.white, size: 28),
                          ),
                          const HorizontalSpace(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextWidget(
                                  text: displayName,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 22,
                                  textColor: ColorUtils.textPrimary,
                                ),
                                Row(
                                  children: [
                                    Container(
                                      width: 8,
                                      height: 8,
                                      decoration: const BoxDecoration(
                                        color: ColorUtils.success,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const HorizontalSpace(width: 6),
                                    const TextWidget(
                                      text: "Active Customer • Order History",
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      textColor: ColorUtils.textSecondary,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.close_rounded, color: ColorUtils.grey600),
                            style: IconButton.styleFrom(
                              backgroundColor: ColorUtils.grey100,
                              hoverColor: ColorUtils.error.withOpacity(0.1),
                              padding: const EdgeInsets.all(10),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Flexible(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // --- Stats Grid Section ---
                            Row(
                              children: [
                                _buildStatCard("Total Orders", "12", Icons.shopping_bag_outlined, ColorUtils.primary),
                                const HorizontalSpace(width: 16),
                                _buildStatCard("Total Spent", "\$482.50", Icons.payments_outlined, ColorUtils.success),
                                const HorizontalSpace(width: 16),
                                _buildStatCard("Loyalty Points", "128 pts", Icons.auto_awesome_rounded, ColorUtils.warning),
                              ],
                            ),
                            const VerticalSpace(height: 32),

                            // --- Recent Orders Section ---
                            Row(
                              children: [
                                Container(
                                  width: 4,
                                  height: 20,
                                  decoration: BoxDecoration(
                                    color: ColorUtils.primary,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                const HorizontalSpace(width: 10),
                                const TextWidget(
                                  text: "Recent Activity",
                                  fontWeight: FontWeight.w800,
                                  fontSize: 18,
                                  textColor: ColorUtils.textPrimary,
                                ),
                                const Spacer(),
                                TextButton.icon(
                                  onPressed: () {},
                                  icon: const Icon(Icons.filter_list_rounded, size: 18),
                                  label: const TextWidget(text: "Filter", fontSize: 13, fontWeight: FontWeight.w600),
                                  style: TextButton.styleFrom(foregroundColor: ColorUtils.primary),
                                )
                              ],
                            ),
                            const VerticalSpace(height: 16),
                            _buildOrderRow("P-3304558", "26 May, 2024", "POS", "Take Away", "\$52.80", "Completed"),
                            _buildOrderRow("P-3304542", "22 May, 2024", "Web", "Delivery", "\$34.20", "Pending"),
                            
                            const VerticalSpace(height: 24),

                            // --- Elegant Toggle Section ---
                            InkWell(
                              onTap: () => setState(() => isShowingBookings = !isShowingBookings),
                              borderRadius: BorderRadius.circular(16),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                                decoration: BoxDecoration(
                                  color: isShowingBookings ? ColorUtils.primary.withOpacity(0.05) : ColorUtils.surface,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: isShowingBookings ? ColorUtils.primary.withOpacity(0.3) : ColorUtils.border,
                                    width: 1.5,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      isShowingBookings ? Icons.event_available_rounded : Icons.event_note_rounded,
                                      color: isShowingBookings ? ColorUtils.primary : ColorUtils.grey600,
                                      size: 22,
                                    ),
                                    const HorizontalSpace(width: 16),
                                    Expanded(
                                      child: TextWidget(
                                        text: "Booking History",
                                        fontWeight: FontWeight.w700,
                                        fontSize: 15,
                                        textColor: isShowingBookings ? ColorUtils.primary : ColorUtils.textPrimary,
                                      ),
                                    ),
                                    Icon(
                                      isShowingBookings ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                                      color: isShowingBookings ? ColorUtils.primary : ColorUtils.grey400,
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            if (isShowingBookings) ...[
                              const VerticalSpace(height: 20),
                              // --- Booking Overview ---
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: ColorUtils.surface,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(color: ColorUtils.border, width: 0.5),
                                ),
                                child: Row(
                                  children: [
                                    _buildMiniStat("Completed", "8", ColorUtils.success),
                                    _buildVerticalDivider(),
                                    _buildMiniStat("No Show", "1", ColorUtils.error),
                                    _buildVerticalDivider(),
                                    _buildMiniStat("Cancelled", "2", ColorUtils.grey500),
                                  ],
                                ),
                              ),
                              const VerticalSpace(height: 16),
                              _buildBookingRow("50437", "30 May", "Website", "2", "Confirmed"),
                              _buildBookingRow("24944", "21 June", "POS", "4", "Completed"),
                            ],
                            const VerticalSpace(height: 12),
                          ],
                        ),
                      ),
                    ),
                    
                    // --- Footer Actions ---
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: const BoxDecoration(
                        color: ColorUtils.surface,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(24),
                          bottomRight: Radius.circular(24),
                        ),
                        border: Border(top: BorderSide(color: ColorUtils.border, width: 0.5)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          OutlinedButton(
                            onPressed: () => Navigator.pop(context),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              side: const BorderSide(color: ColorUtils.border),
                            ),
                            child: const TextWidget(text: "Close", fontWeight: FontWeight.w600, fontSize: 14),
                          ),
                          const HorizontalSpace(width: 12),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: ColorUtils.primary,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              elevation: 0,
                            ),
                            child: const TextWidget(text: "New Reservation", fontWeight: FontWeight.w700, fontSize: 14, textColor: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildVerticalDivider() {
    return Container(
      height: 30,
      width: 1,
      color: ColorUtils.border,
      margin: const EdgeInsets.symmetric(horizontal: 8),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: ColorUtils.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: ColorUtils.border, width: 0.5),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.08),
              blurRadius: 15,
              offset: const Offset(0, 8),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const VerticalSpace(height: 16),
            TextWidget(
              text: value,
              fontWeight: FontWeight.w800,
              fontSize: 20,
              textColor: ColorUtils.textPrimary,
            ),
            TextWidget(
              text: label,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              textColor: ColorUtils.textSecondary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniStat(String label, String value, Color color) {
    return Expanded(
      child: Column(
        children: [
          TextWidget(
            text: value,
            fontSize: 16,
            fontWeight: FontWeight.w800,
            textColor: color,
          ),
          const VerticalSpace(height: 4),
          TextWidget(
            text: label,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            textColor: ColorUtils.textSecondary,
            letterSpacing: 0.5,
          ),
        ],
      ),
    );
  }

  Widget _buildOrderRow(String id, String date, String platform, String type, String total, String status) {
    Color statusColor = status == "Completed" ? ColorUtils.success : ColorUtils.warning;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ColorUtils.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ColorUtils.border, width: 0.5),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: ColorUtils.grey100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.receipt_long_rounded, color: ColorUtils.grey600, size: 20),
              ),
              const HorizontalSpace(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        TextWidget(text: id, fontWeight: FontWeight.w800, fontSize: 15, textColor: ColorUtils.textPrimary),
                        const HorizontalSpace(width: 8),
                        _buildBadge(platform, ColorUtils.grey600),
                      ],
                    ),
                    const VerticalSpace(height: 4),
                    TextWidget(text: "$date • $type", fontSize: 13, fontWeight: FontWeight.w500, textColor: ColorUtils.textSecondary),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  TextWidget(text: total, fontWeight: FontWeight.w800, fontSize: 17, textColor: ColorUtils.primary),
                  _buildBadge(status, statusColor, isSmall: true),
                ],
              ),
            ],
          ),
          const VerticalSpace(height: 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.refresh_rounded, size: 16),
                  label: const TextWidget(text: "Repeat Order", fontSize: 13, fontWeight: FontWeight.w700, textColor: Colors.white),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorUtils.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
              const HorizontalSpace(width: 10),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.all(10),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  side: const BorderSide(color: ColorUtils.border),
                ),
                child: const Icon(Icons.more_horiz_rounded, color: ColorUtils.grey600, size: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(String text, Color color, {bool isSmall = false}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: isSmall ? 6 : 8, vertical: isSmall ? 2 : 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: TextWidget(
        text: text.toUpperCase(),
        fontSize: isSmall ? 9 : 10,
        fontWeight: FontWeight.w800,
        textColor: color,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildBookingRow(String id, String date, String platform, String people, String status) {
    Color statusColor = status == "Completed" ? ColorUtils.success : ColorUtils.info;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: ColorUtils.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ColorUtils.border, width: 0.5),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.calendar_today_rounded, color: statusColor, size: 18),
          ),
          const HorizontalSpace(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidget(text: "Booking #$id", fontWeight: FontWeight.w700, fontSize: 14, textColor: ColorUtils.textPrimary),
                TextWidget(text: "$date • $platform", fontSize: 12, fontWeight: FontWeight.w500, textColor: ColorUtils.textSecondary),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  const Icon(Icons.people_alt_rounded, size: 14, color: ColorUtils.grey500),
                  const HorizontalSpace(width: 4),
                  TextWidget(text: "$people Guests", fontSize: 12, fontWeight: FontWeight.w700, textColor: ColorUtils.textPrimary),
                ],
              ),
              const VerticalSpace(height: 4),
              _buildBadge(status, statusColor, isSmall: true),
            ],
          ),
          const HorizontalSpace(width: 12),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.arrow_forward_ios_rounded, size: 14),
            style: IconButton.styleFrom(
              backgroundColor: ColorUtils.grey50,
              padding: const EdgeInsets.all(8),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DashboardWorkingController>(
      builder: (context, controller, child) {
        return InkWell(
          onTap: _openCustomerSelectionDialog,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            width: double.infinity,
            decoration: BoxDecoration(
              color: ColorUtils.grey50,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: ColorUtils.border),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextWidget(
                    text: controller.selectedCustomerName,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    textColor: ColorUtils.textPrimary
                  ),
                ),
                if (controller.selectedCustomerName != 'Add Customer Info')
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: InkWell(
                      onTap: () => controller.clearSelectedCustomer(),
                      child: const Icon(
                        Icons.close_rounded,
                        size: 18,
                        color: ColorUtils.error,
                      ),
                    ),
                  ),
                GestureDetector(
                  onTap: _openCustomerSelectionDialog,
                  child: const Icon(
                    Icons.person_add_alt_1_rounded,
                    size: 22,
                    color: ColorUtils.primary,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ==========================================
// THE RIGHT-ALIGNED DIALOG COMPONENT
// ==========================================
class SelectCustomerDialog extends StatefulWidget {
  const SelectCustomerDialog({super.key});

  @override
  State<SelectCustomerDialog> createState() => _SelectCustomerDialogState();
}

class _SelectCustomerDialogState extends State<SelectCustomerDialog> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.trim().toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Common Dialog Runner for Add & Edit Actions
  void _openCustomerDialog({
    required bool isEditMode,
    required bool isIndividual,
    IndividualFieldModel? individualModel,
    BusinessFieldModel? businessModel,
  }) {
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierLabel: '',
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (context, animation, secondaryAnimation) {
        return Align(
          alignment: Alignment.centerRight,
          child: AddAndEditNewCustomerDialog(
            isEditMode: isEditMode,
            isIndividual: isIndividual,
            individualModel: individualModel,
            businessModel: businessModel,
          ),
        );
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1, 0),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
          child: child,
        );
      },
    );
  }

  // =========================================================================
  // CORE TRANSFORMATION FUNCTION: Puts data inside models without list deletion
  // =========================================================================

  void _viewUserDetails(dynamic customer, {bool showHistory = false}) async {
    final individualBox = HiveBoxes.individualSelectedCustomerDB();
    final businessBox = HiveBoxes.businessSelectedCustomerDB();

    if (customer is IndividualFieldModel) {
      await individualBox.clear();
      await businessBox.clear();

      final selectedIndividual = IndividualFieldsModelForSelectedCustomer(
        name: customer.name,
        phone: customer.phone,
        email: customer.email,
        city: customer.city ?? '',
        state: customer.state ?? '',
        pinCode: customer.pinCode ?? '',
        altPhone: customer.altPhone ?? '',
        address: customer.address,
      );

      // 2. Data add kiya
      await individualBox.add(selectedIndividual);

      if (mounted) {
        Provider.of<HoldCustomerDetailsBeforePayNowController>(context, listen: false)
            .setOrderCustomerDetails(selectedIndividual);
      }

      if (individualBox.isNotEmpty) {
        final addedIndividual = individualBox.values.first;
        print("🎯 ============= HIVEDB: INDIVIDUAL CUSTOMER ADDED =============");
        print("Name: ${addedIndividual.name}");
        print("Phone: ${addedIndividual.phone}");
        print("Email: ${addedIndividual.email}");
        print("Address: ${addedIndividual.address}");
        print("City/State: ${addedIndividual.city}, ${addedIndividual.state}");
        print("================================================================");
      }

      if (mounted) {
        Navigator.pop(context, {"customer": selectedIndividual, "showHistory": showHistory});
      }

    } else if (customer is BusinessFieldModel) {
      // 1. Previous data clear kiya
      await individualBox.clear();
      await businessBox.clear();

      final selectedBusiness = BusinessFieldModelForSelectedCustomer(
        name: customer.name,
        phone: customer.phone,
        email: customer.email,
        city: customer.city ?? '',
        state: customer.state ?? '',
        pinCode: customer.pinCode ?? '',
        altPhone: customer.altPhone ?? '',
        address: customer.address ?? '',
        businessName: customer.businessName,
        tradingName: customer.tradingName ?? '',
        businessPhone: customer.businessPhone ?? '',
        businessCity: customer.businessCity ?? '',
        businessEmail: customer.businessEmail ?? '',
        businessState: customer.businessState ?? '',
        businessAbn: customer.businessAbn ?? '',
        businessPincode: customer.businessPincode ?? '',
        creditLimit: customer.creditLimit,
        discountValue: customer.discountValue ?? '0',
        discountType: customer.discountType ?? 'percentage',
        businessAddress: customer.businessAddress,
        deliveryPersonName: customer.deliveryPersonName ?? '',
        deliveryPosition: customer.deliveryPosition ?? '',
        deliveryPhone: customer.deliveryPhone ?? '',
        deliveryCity: customer.deliveryCity ?? '',
        deliveryState: customer.deliveryState ?? '',
        deliveryPincode: customer.deliveryPincode ?? '',
        deliveryAddress: customer.deliveryAddress ?? '',
        referenceName: customer.referenceName ?? '',
        referencePhone: customer.referencePhone ?? '',
        referenceAddress: customer.referenceAddress ?? '',
      );

      // 2. Data add kiya
      await businessBox.add(selectedBusiness);

      if (mounted) {
        Provider.of<HoldCustomerDetailsBeforePayNowController>(context, listen: false)
            .setOrderCustomerDetails(selectedBusiness);
      }

      // 🔥 3. PRINT DATA AFTER ADDED (From Database)
      if (businessBox.isNotEmpty) {
        final addedBusiness = businessBox.values.first;
        print("🏢 ============= HIVEDB: BUSINESS CUSTOMER ADDED =============");
        print("Business Name: ${addedBusiness.businessName}");
        print("Trading Name: ${addedBusiness.tradingName}");
        print("Contact Person: ${addedBusiness.name}");
        print("Phone: ${addedBusiness.phone}");
        print("Discount: ${addedBusiness.discountValue} (${addedBusiness.discountType})");
        print("==============================================================");
      }

      if (mounted) {
        Navigator.pop(context, {"customer": selectedBusiness, "showHistory": showHistory});
      }
    }
  }
  //IndividualFieldsModelForSelectedCustomer and BusinessFieldModelForSelectedCustomer  jab main select karung to is me data add ho jana chaiye again select karung to previous wala data delete new wala data add ye process hai
  // active_selection banane ka need nhi hai because special isiliye ye banaye hai IndividualFieldsModelForSelectedCustomer and BusinessFieldModelForSelectedCustomer
  // void _viewUserDetails(dynamic customer, {bool showHistory = false}) async {
  //   if (customer is IndividualFieldModel) {
  //     final selectedIndividual = IndividualFieldsModelForSelectedCustomer(
  //       name: customer.name,
  //       phone: customer.phone,
  //       email: customer.email,
  //       city: customer.city ?? '',
  //       state: customer.state ?? '',
  //       pinCode: customer.pinCode ?? '',
  //       altPhone: customer.altPhone ?? '',
  //       address: customer.address,
  //     );
  //
  //     // Putting inside Selected Customer Box (List Box untouched)
  //     await HiveBoxes.individualSelectedCustomerDB().put('active_selection', selectedIndividual);
  //     if (mounted) {
  //       // Pop Selection Dialog with result to trigger detail dialog in parent context
  //       Navigator.pop(context, {"customer": selectedIndividual, "showHistory": showHistory});
  //     }
  //
  //   } else if (customer is BusinessFieldModel) {
  //     final selectedBusiness = BusinessFieldModelForSelectedCustomer(
  //       name: customer.name,
  //       phone: customer.phone,
  //       email: customer.email,
  //       city: customer.city ?? '',
  //       state: customer.state ?? '',
  //       pinCode: customer.pinCode ?? '',
  //       altPhone: customer.altPhone ?? '',
  //       address: customer.address ?? '',
  //
  //       businessName: customer.businessName,
  //       tradingName: customer.tradingName ?? '',
  //       businessPhone: customer.businessPhone ?? '',
  //       businessCity: customer.businessCity ?? '',
  //       businessEmail: customer.businessEmail ?? '',
  //       businessState: customer.businessState ?? '',
  //       businessAbn: customer.businessAbn ?? '',
  //       businessPincode: customer.businessPincode ?? '',
  //       creditLimit: customer.creditLimit,
  //       discountValue: customer.discountValue ?? '0',
  //       discountType: customer.discountType ?? 'percentage',
  //       businessAddress: customer.businessAddress,
  //
  //       deliveryPersonName: customer.deliveryPersonName ?? '',
  //       deliveryPosition: customer.deliveryPosition ?? '',
  //       deliveryPhone: customer.deliveryPhone ?? '',
  //       deliveryCity: customer.deliveryCity ?? '',
  //       deliveryState: customer.deliveryState ?? '',
  //       deliveryPincode: customer.deliveryPincode ?? '',
  //       deliveryAddress: customer.deliveryAddress ?? '',
  //
  //       referenceName: customer.referenceName ?? '',
  //       referencePhone: customer.referencePhone ?? '',
  //       referenceAddress: customer.referenceAddress ?? '',
  //     );
  //
  //     // Overwriting active business selection index reference mapping safely
  //     await HiveBoxes.businessSelectedCustomerDB().put('active_selection', selectedBusiness);
  //     if (mounted) {
  //       // Pop Selection Dialog with result to trigger detail dialog in parent context
  //       Navigator.pop(context, {"customer": selectedBusiness, "showHistory": showHistory});
  //     }
  //   }
  // }



  @override
  Widget build(BuildContext context) {
    double customWidth = MediaQuery.of(context).size.width * 0.35;
    if (customWidth < 300) customWidth = 300;
    if (customWidth > 400) customWidth = 400;

    return Align(
      alignment: Alignment.centerRight,
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: customWidth,
          height: double.infinity,
          margin: const EdgeInsets.all(12),
          padding: const EdgeInsets.all(20.0),
          decoration: BoxDecoration(
              color: ColorUtils.surface,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 16,
                  spreadRadius: 2,
                )
              ]),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Header Section ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextWidget(
                          text: 'Select Customer',
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          textColor: ColorUtils.textPrimary,
                        ),
                        VerticalSpace(height: 4),
                        TextWidget(
                          text: 'Search and manage',
                          fontWeight: FontWeight.normal,
                          fontSize: 12,
                          textColor: ColorUtils.textSecondary,
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      _openCustomerDialog(isEditMode: false, isIndividual: true);
                    },
                    icon: const Icon(Icons.add, size: 16, color: Colors.white),
                    label: const TextWidget(text: 'Add Customer', fontSize: 12, fontWeight: FontWeight.w600, textColor: Colors.white),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF5D44F2),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      elevation: 0,
                    ),
                  )
                ],
              ),
              const VerticalSpace(height: 16),

              // --- Search Bar Component ---
              Row(
                children: [
                  Expanded(
                    child: TextFieldWidget(
                      controller: _searchController,
                      borderRadius: 8,
                      hintText: 'Search customer name or phone...',
                      preFixIcon: const Icon(Icons.search, color: ColorUtils.grey500, size: 20),
                    ),
                  ),
                  const HorizontalSpace(width: 8),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      border: Border.all(color: ColorUtils.border),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.tune, color: ColorUtils.grey600, size: 20),
                  )
                ],
              ),
              const VerticalSpace(height: 12),

              // --- Reactive Multi-Box Stream Builder ---
              Expanded(
                child: ValueListenableBuilder(
                  valueListenable: HiveBoxes.individualFieldDB().listenable(),
                  builder: (context, Box<IndividualFieldModel> indBox, _) {
                    return ValueListenableBuilder(
                      valueListenable: HiveBoxes.businessFieldDB().listenable(),
                      builder: (context, Box<BusinessFieldModel> busBox, _) {

                        final List<dynamic> allEntries = [];
                        allEntries.addAll(indBox.values);
                        allEntries.addAll(busBox.values);

                        final filteredCustomers = allEntries.where((item) {
                          if (item is IndividualFieldModel) {
                            return item.name.toLowerCase().contains(_searchQuery) ||
                                item.phone.toLowerCase().contains(_searchQuery);
                          } else if (item is BusinessFieldModel) {
                            return item.businessName.toLowerCase().contains(_searchQuery) ||
                                item.name.toLowerCase().contains(_searchQuery) ||
                                item.phone.toLowerCase().contains(_searchQuery);
                          }
                          return false;
                        }).toList();

                        if (filteredCustomers.isEmpty) {
                          return const Center(
                            child: TextWidget(
                              text: 'No matching customers found.',
                              textColor: ColorUtils.textSecondary,
                              fontSize: 13,
                            ),
                          );
                        }

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextWidget(
                              text: 'Showing ${filteredCustomers.length} entries',
                              fontSize: 11,
                              textColor: ColorUtils.grey500,
                            ),
                            const VerticalSpace(height: 12),
                            Expanded(
                              child: ListView.separated(
                                itemCount: filteredCustomers.length,
                                separatorBuilder: (_, __) => const VerticalSpace(height: 10),
                                itemBuilder: (context, index) {
                                  final customer = filteredCustomers[index];

                                  final bool isInd = customer is IndividualFieldModel;
                                  final String displayName = isInd ? customer.name : customer.businessName;
                                  final String displayPhone = customer.phone;
                                  final String displayEmail = customer.email;
                                  final Color segmentColor = isInd ? Colors.deepPurple : Colors.teal;
                                  final String typeLabel = isInd ? "INDIVIDUAL" : "BUSINESS";

                                  String initials = displayName.split(' ').map((e) => e.isNotEmpty ? e[0] : '').join().toUpperCase();
                                  if (initials.length > 2) initials = initials.substring(0, 2);

                                  return InkWell(
                                    onTap: () => _viewUserDetails(customer, showHistory: false),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: ColorUtils.surface,
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(color: ColorUtils.grey100),
                                      ),
                                      clipBehavior: Clip.antiAlias,
                                      child: IntrinsicHeight(
                                        child: Row(
                                          children: [
                                            Container(width: 4, color: segmentColor),
                                            const HorizontalSpace(width: 10),
                                            CircleAvatar(
                                              radius: 18,
                                              backgroundColor: segmentColor.withOpacity(0.1),
                                              child: TextWidget(
                                                text: initials.isEmpty ? "C" : initials,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 12,
                                                textColor: segmentColor,
                                              ),
                                            ),
                                            const HorizontalSpace(width: 10),
                                            Expanded(
                                              child: Padding(
                                                padding: const EdgeInsets.symmetric(vertical: 8),
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        Expanded(
                                                          child: TextWidget(
                                                            text: displayName,
                                                            fontWeight: FontWeight.bold,
                                                            fontSize: 14,
                                                            textColor: ColorUtils.textPrimary,
                                                            overflow: TextOverflow.ellipsis,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    const VerticalSpace(height: 2),
                                                    Row(
                                                      mainAxisSize: MainAxisSize.min,
                                                      children: [
                                                        const Icon(Icons.phone, size: 12, color: ColorUtils.grey500),
                                                        const HorizontalSpace(width: 4),
                                                        TextWidget(text: displayPhone, fontSize: 11, textColor: ColorUtils.textSecondary),
                                                      ],
                                                    ),
                                                    const VerticalSpace(height: 2),
                                                    Row(
                                                      children: [
                                                        const Icon(Icons.email_outlined, size: 14, color: ColorUtils.grey500),
                                                        const HorizontalSpace(width: 5),
                                                        Expanded(
                                                          child: TextWidget(
                                                            text: displayEmail.isEmpty ? 'No Email Provided' : displayEmail,
                                                            fontSize: 11,
                                                            textColor: ColorUtils.textSecondary,
                                                            overflow: TextOverflow.ellipsis,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    const VerticalSpace(height: 4),
                                                    Row(
                                                      children: [
                                                        TextWidget(text: '$typeLabel ', fontSize: 10, fontWeight: FontWeight.bold, textColor: ColorUtils.grey500),
                                                        Container(
                                                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                                                          decoration: BoxDecoration(
                                                            color: const Color(0xFFECFDF5),
                                                            borderRadius: BorderRadius.circular(4),
                                                          ),
                                                          child: TextWidget(
                                                            text: isInd ? '0.00' : (customer as BusinessFieldModel).creditLimit,
                                                            fontSize: 11,
                                                            fontWeight: FontWeight.bold,
                                                            textColor: ColorUtils.success,
                                                          ),
                                                        )
                                                      ],
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ),

                                            // Dynamic Data Edit Mapping Trigger
                                            GestureDetector(
                                              onTap: () {
                                                _openCustomerDialog(
                                                  isEditMode: true,
                                                  isIndividual: isInd,
                                                  individualModel: isInd ? customer : null,
                                                  businessModel: !isInd ? customer as BusinessFieldModel : null,
                                                );
                                              },
                                              child: Container(
                                                  padding: const EdgeInsets.all(5.5),
                                                  decoration: BoxDecoration(
                                                    border: Border.all(color: ColorUtils.border),
                                                    borderRadius: BorderRadius.circular(6),
                                                  ),
                                                  child: const Icon(Icons.edit_outlined, color: ColorUtils.primary, size: 15)),
                                            ),
                                            const HorizontalSpace(width: 8),
                                            Padding(
                                              padding: const EdgeInsets.only(right: 8.0),
                                              child: InkWell(
                                                onTap: () => _viewUserDetails(customer, showHistory: true),
                                                child: Container(
                                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                                  decoration: BoxDecoration(
                                                    color: const Color(0xFF5D44F2),
                                                    borderRadius: BorderRadius.circular(6),
                                                  ),
                                                  child: const Row(
                                                    children: [
                                                      Icon(Icons.visibility_outlined, size: 14, color: Colors.white),
                                                      HorizontalSpace(width: 5),
                                                      TextWidget(
                                                        text: 'View',
                                                        fontSize: 13,
                                                        fontWeight: FontWeight.w500,
                                                        textColor: Colors.white,
                                                      ),
                                                      HorizontalSpace(width: 10),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
              ),
              const VerticalSpace(height: 12),

              // --- Footer Interface ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      _buildPageNavButton(Icons.chevron_left, enabled: false),
                      const HorizontalSpace(width: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFF5D44F2),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const TextWidget(text: '1', fontSize: 11, fontWeight: FontWeight.bold, textColor: Colors.white),
                      ),
                      const HorizontalSpace(width: 4),
                      _buildPageNavButton(Icons.chevron_right, enabled: false),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                    decoration: BoxDecoration(
                      border: Border.all(color: ColorUtils.border),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Row(
                      children: [
                        TextWidget(text: '10/p', fontSize: 11, textColor: ColorUtils.textSecondary),
                        Icon(Icons.arrow_drop_down, size: 16),
                      ],
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPageNavButton(IconData icon, {required bool enabled}) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        border: Border.all(color: ColorUtils.border),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Icon(icon, size: 16, color: enabled ? ColorUtils.grey700 : ColorUtils.grey300),
    );
  }
}