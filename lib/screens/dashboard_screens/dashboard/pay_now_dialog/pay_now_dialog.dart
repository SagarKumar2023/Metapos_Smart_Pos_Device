import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:metapos_mini/screens/controller/cart_all_Items_total_price_controller.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/dashboard_working_controller.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard/pay_now_dialog/pay_now_dialog_controller.dart';
import 'package:metapos_mini/screens/controller/hold_customer_details_before_pay_now_controller.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/error_dialog.dart';
import 'package:metapos_mini/widgets/text_widget.dart';
import 'package:metapos_mini/widgets/textfield_widget.dart';
import 'package:provider/provider.dart';

class PayNowDialog extends StatefulWidget {
  const PayNowDialog({super.key});

  @override
  State<PayNowDialog> createState() => _PayNowDialogState();
}

class _PayNowDialogState extends State<PayNowDialog> {

  @override
  Widget build(BuildContext context) {
    return Consumer2<PayNowDialogController, CartAllItemsTotalPriceController>(
      builder: (context, controller, cartController, child) {
        double payableAmount = cartController.payableAmount;
        double totalPaidAmount = controller.getTotalPaidAmount(payableAmount);
        double remainingBalance = controller.getRemainingBalance(payableAmount);

        return Dialog(
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          backgroundColor: ColorUtils.surface,
          insetPadding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 680),
            padding: const EdgeInsets.all(28),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Modern Clean Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const TextWidget(text: 'Complete Payment', fontWeight: FontWeight.w800, fontSize: 22, textColor: ColorUtils.textPrimary),
                          const VerticalSpace(height: 4),
                          TextWidget(text: 'Select processing node and checkout method', fontWeight: FontWeight.w500, fontSize: 13, textColor: Colors.grey.shade500),
                        ],
                      ),
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                          controller.resetSelection();
                        },
                        icon: Icon(Icons.close_rounded, color: Colors.grey.shade400, size: 24),
                        style: IconButton.styleFrom(backgroundColor: Colors.grey.shade100, padding: const EdgeInsets.all(8)),
                      )
                    ],
                  ),
                  const VerticalSpace(height: 24),

                  // Redesigned Horizontal Segment Tab Control
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildPaymentTab("CASH", Icons.payments_outlined, controller),
                          _buildPaymentTab("CARD", Icons.credit_card_rounded, controller),
                          _buildPaymentTab("UBER", Icons.local_taxi_rounded, controller),
                          _buildPaymentTab("DOORDASH", Icons.delivery_dining_rounded, controller),
                          _buildPaymentTab("TYRO", Icons.contactless_rounded, controller),
                          _buildPaymentTab("OTHER", Icons.more_horiz_rounded, controller),
                        ],
                      ),
                    ),
                  ),
                  const VerticalSpace(height: 24),
                  if (controller.selectedPaymentMethod == "Split Payment" && controller.selectedDenominations.isNotEmpty) ...[
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.grey.shade50, Colors.white],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.grey.shade200),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))
                        ]
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: ColorUtils.primary.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(Icons.account_tree_rounded, color: ColorUtils.primary, size: 20),
                              ),
                              const HorizontalSpace(width: 12),
                              const TextWidget(text: "Selected Payment Breakdown", fontWeight: FontWeight.w800, fontSize: 16, textColor: ColorUtils.textPrimary),
                            ],
                          ),
                          const VerticalSpace(height: 16),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: controller.selectedDenominations.map((item) {
                              String method = item['method'] ?? "OTHER";
                              double amount = item['amount'] ?? 0.0;
                              return Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: Colors.grey.shade100),
                                  boxShadow: [
                                    BoxShadow(color: Colors.black.withOpacity(0.01), blurRadius: 4, offset: const Offset(0, 2))
                                  ],
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(_getPaymentIcon(method), size: 14, color: _getPaymentIconColor(method)),
                                    const HorizontalSpace(width: 8),
                                    TextWidget(text: method, fontWeight: FontWeight.w600, fontSize: 12, textColor: ColorUtils.textSecondary),
                                    const HorizontalSpace(width: 4),
                                    TextWidget(text: "\$${amount.toStringAsFixed(2)}", fontWeight: FontWeight.w800, fontSize: 13, textColor: ColorUtils.primary),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                    const VerticalSpace(height: 24),
                  ] else ...[
                    SizedBox(),
                    // TextWidget(
                    //     text: "Other Payment Method :- ",
                    //     fontWeight: FontWeight.w800,
                    //     fontSize: 18,
                    //     textColor: remainingBalance >= 0 ? const Color(0xFF15803D) : const Color(0xFFB91C1C)
                    // ),
                    // const VerticalSpace(height: 24),
                  ],

                  // CONDITION 1: Gift Card Toggle Row
                  if (["CASH", "CARD", "UBER", "DOORDASH", "TYRO"].contains(controller.selectedPaymentMethod)) ...[
                    InkWell(
                      onTap: () {
                        if (!controller.useGiftCard) {
                          _showGiftCardInputDialog(context, controller, payableAmount);
                        } else {
                          controller.setUseGiftCard(false);
                        }
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        decoration: BoxDecoration(
                          color: controller.useGiftCard ? const Color(0xFFF0FDF4) : ColorUtils.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: controller.useGiftCard ? const Color(0xFFBBF7D0) : Colors.grey.shade200, width: 1.5),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                  color: controller.useGiftCard ? const Color(0xFFDCFCE7) : Colors.orange.shade50,
                                  borderRadius: BorderRadius.circular(12)
                              ),
                              child: Icon(Icons.card_giftcard_rounded, color: controller.useGiftCard ? const Color(0xFF16A34A) : Colors.orange, size: 20),
                            ),
                            const HorizontalSpace(width: 14),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TextWidget(text: 'Apply Corporate Gift Voucher', fontWeight: FontWeight.w700, fontSize: 14, textColor: ColorUtils.textPrimary),
                                  VerticalSpace(height: 2),
                                  TextWidget(text: 'Deduct and complete transaction balances using external store credits', fontWeight: FontWeight.w400, fontSize: 11, textColor: ColorUtils.textSecondary),
                                ],
                              ),
                            ),
                            Switch.adaptive(
                              value: controller.useGiftCard,
                              activeColor: const Color(0xFF16A34A),
                              onChanged: (val) {
                                if (val) {
                                  _showGiftCardInputDialog(context, controller, payableAmount);
                                } else {
                                  controller.setUseGiftCard(false);
                                }
                              },
                            )
                          ],
                        ),
                      ),
                    ),
                    const VerticalSpace(height: 20),
                  ],

                  // CONDITION 2: Cash Core Section
                  if (controller.selectedPaymentMethod == "CASH") ...[
                    // Flat Minimalist Payable View Banner
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                          color: Colors.grey.shade900,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(color: Colors.grey.shade900.withOpacity(0.12), blurRadius: 16, offset: const Offset(0, 8))
                          ]
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextWidget(text: 'Total Payable amount'.toUpperCase(), fontWeight: FontWeight.w600, fontSize: 11, textColor: Colors.grey.shade400),
                              const VerticalSpace(height: 6),
                              TextWidget(text: '\$ ${payableAmount.toStringAsFixed(2)}', fontWeight: FontWeight.w900, fontSize: 38, textColor: Colors.white),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(14)),
                            child: const Icon(Icons.receipt_long_rounded, size: 28, color: Colors.white),
                          )
                        ],
                      ),
                    ),
                    const VerticalSpace(height: 24),

                    // Modern Pill Options Checks
                    Row(
                      children: [
                        _buildFilterChip('Custom Amount', controller.customAmount, (val) => controller.toggleCustomAmount()),
                        const HorizontalSpace(width: 12),
                        _buildFilterChip('Exact Amount', controller.exactAmount, (val) => controller.toggleExactAmount(payableAmount)),
                      ],
                    ),
                    const VerticalSpace(height: 20),

                    // Custom Amount TextField
                    if (controller.customAmount) ...[
                      TextFieldWidget(
                        controller: controller.customAmountController,
                        borderRadius: 14,
                        hintText: 'Enter custom amount',
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        inputFormatter: [
                          FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,3}')),
                        ],
                        onChanged: (val) => controller.notifyListeners(), // Refresh summary UI on typing
                        preFixIcon: const Icon(Icons.attach_money_rounded, color: ColorUtils.primary),
                      ),
                      const VerticalSpace(height: 20),
                    ],
                    // Cash Grid Button Setup - Hide if customAmount is true
                    if (!controller.customAmount && !controller.exactAmount ) ...[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildDenominationButton("\$1", controller.onDenominationClicked),
                          _buildDenominationButton("\$2", controller.onDenominationClicked),
                          _buildDenominationButton("\$5", controller.onDenominationClicked),
                          _buildDenominationButton("\$10", controller.onDenominationClicked),
                          _buildDenominationButton("\$20", controller.onDenominationClicked),
                          _buildDenominationButton("\$50", controller.onDenominationClicked),
                        ],
                      ),
                      const VerticalSpace(height: 24),
                    ],

                    // Modern Sleek Table - Hide if customAmount is true
                    if (!controller.customAmount && controller.selectedDenominations.isNotEmpty) ...[
                      Container(
                        decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.grey.shade100)
                        ),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              child: Row(
                                children: [
                                  Expanded(flex: 2, child: TextWidget(text: 'S.NO', fontWeight: FontWeight.w700, fontSize: 11, textColor: Colors.grey.shade500)),
                                  Expanded(flex: 3, child: TextWidget(text: 'VALUE', fontWeight: FontWeight.w700, fontSize: 11, textColor: Colors.grey.shade500)),
                                  Expanded(flex: 3, child: TextWidget(text: 'QTY', fontWeight: FontWeight.w700, fontSize: 11, textColor: Colors.grey.shade500)),
                                  Expanded(flex: 3, child: TextWidget(text: 'AMOUNT', fontWeight: FontWeight.w700, fontSize: 11, textColor: Colors.grey.shade500)),
                                  const SizedBox(width: 28),
                                ],
                              ),
                            ),
                            const Divider(height: 1, thickness: 1, color: Color(0xFFF1F5F9)),
                            ListView.builder(
                              shrinkWrap: true,
                              padding: EdgeInsets.zero,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: controller.selectedDenominations.length,
                              itemBuilder: (context, index) {
                                final item = controller.selectedDenominations[index];
                                return Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                  child: Row(
                                    children: [
                                      Expanded(flex: 2, child: TextWidget(text: '${index + 1}', fontWeight: FontWeight.w600, fontSize: 13, textColor: ColorUtils.textSecondary)),
                                      Expanded(flex: 3, child: TextWidget(text: '\$${item['value'].toStringAsFixed(2)}', fontWeight: FontWeight.bold, fontSize: 13, textColor: ColorUtils.textPrimary)),
                                      Expanded(flex: 3, child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                        margin: const EdgeInsets.only(right: 10),
                                        decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(6)),
                                        child: TextWidget(text: '${item['qty']}', fontWeight: FontWeight.w800, fontSize: 12, textColor: ColorUtils.textPrimary),
                                      )),
                                      Expanded(flex: 3, child: TextWidget(text: '\$${item['amount'].toStringAsFixed(2)}', fontWeight: FontWeight.w800, fontSize: 13, textColor: ColorUtils.primary)),
                                      IconButton(
                                        icon: Icon(Icons.remove_circle_outline_rounded, size: 18, color: Colors.red.shade400),
                                        style: IconButton.styleFrom(visualDensity: VisualDensity.compact),
                                        onPressed: () => controller.removeDenomination(index),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      const VerticalSpace(height: 24),
                    ],

                    // Cards For Summary Block Values
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                                color: ColorUtils.surface,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: Colors.grey.shade200)
                            ),
                            child: Row(
                              children: [
                                CircleAvatar(radius: 18, backgroundColor: Colors.blue.shade50, child: Icon(Icons.wallet_rounded, color: Colors.blue.shade600, size: 18)),
                                const HorizontalSpace(width: 12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextWidget(text: 'Paid', fontWeight: FontWeight.w600, fontSize: 12, textColor: Colors.grey.shade500),
                                    const VerticalSpace(height: 2),
                                    TextWidget(text: '\$${totalPaidAmount.toStringAsFixed(2)}', fontWeight: FontWeight.w800, fontSize: 18, textColor: ColorUtils.textPrimary),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        const HorizontalSpace(width: 16),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                                color: remainingBalance >= 0 ? const Color(0xFFF0FDF4) : const Color(0xFFFEF2F2),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: remainingBalance >= 0 ? const Color(0xFFDCFCE7) : const Color(0xFFFEE2E2))
                            ),
                            child: Row(
                              children: [
                                CircleAvatar(
                                    radius: 18,
                                    backgroundColor: remainingBalance >= 0 ? const Color(0xFFDCFCE7) : const Color(0xFFFEE2E2),
                                    child: Icon(Icons.change_circle_rounded, color: remainingBalance >= 0 ? const Color(0xFF15803D) : const Color(0xFFB91C1C), size: 18)
                                ),
                                const HorizontalSpace(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      TextWidget(text: remainingBalance >= 0 ? 'Change Due' : 'Deficit Remaining', fontWeight: FontWeight.w600, fontSize: 12, textColor: Colors.grey.shade600),
                                      const VerticalSpace(height: 2),
                                      TextWidget(
                                          text: '\$${remainingBalance.abs().toStringAsFixed(2)}',
                                          fontWeight: FontWeight.w800,
                                          fontSize: 18,
                                          textColor: remainingBalance >= 0 ? const Color(0xFF15803D) : const Color(0xFFB91C1C)
                                      ),
                                    ],
                                  ),
                                ),
                                OutlinedButton(
                                  onPressed: () {},
                                  style: OutlinedButton.styleFrom(
                                      visualDensity: VisualDensity.compact,
                                      backgroundColor: ColorUtils.surface,
                                      side: BorderSide(color: Colors.grey.shade300),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                      padding: const EdgeInsets.symmetric(horizontal: 10)
                                  ),
                                  child: const TextWidget(text: 'Drawer', fontWeight: FontWeight.bold, fontSize: 11, textColor: ColorUtils.textPrimary),
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const VerticalSpace(height: 28),
                  ],

                  // Action Form Elements Row Strip
                  Row(
                    children: [
                      Expanded(
                        flex: 4,
                        child: OutlinedButton.icon(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            side: BorderSide(color: Colors.orange.shade200, width: 1.2),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          ),
                          icon: const Icon(Icons.print_rounded, color: Colors.orange, size: 18),
                          label: const TextWidget(text: 'Print Invoice', fontWeight: FontWeight.bold, fontSize: 14, textColor: Colors.orange),
                        ),
                      ),
                      const HorizontalSpace(width: 14),
                      Expanded(
                        flex: 6,
                        child: ElevatedButton.icon(
                          onPressed: () async {
                            final holdController = Provider.of<HoldCustomerDetailsBeforePayNowController>(context, listen: false);
                            final dashboardController = Provider.of<DashboardWorkingController>(context, listen: false);
                            final payNowController = Provider.of<PayNowDialogController>(context, listen: false);
                            
                            await holdController.finalizeCheckout(
                              dashboardController: dashboardController,
                              payNowController: payNowController,
                            );
                            
                            if (context.mounted) {
                              Navigator.pop(context); // Close PayNowDialog
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Order Finalized Successfully!')),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            backgroundColor: ColorUtils.primary,
                            elevation: 0,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          ),
                          icon: const Icon(Icons.check_circle_rounded, color: ColorUtils.surface, size: 18),
                          label: const TextWidget(text: 'Finalize Checkout', fontWeight: FontWeight.bold, fontSize: 14, textColor: ColorUtils.surface),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showGiftCardInputDialog(BuildContext context, PayNowDialogController controller, double payableAmount) {
    final TextEditingController identityController = TextEditingController();
    final TextEditingController pinController = TextEditingController();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        backgroundColor: ColorUtils.surface,
        insetPadding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
        child: StatefulBuilder(
          builder: (context, setLocalState) {
            return Container(
              constraints: const BoxConstraints(maxWidth: 680),
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Block with Gift Icon & Close button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Color(0xFF8B5CF6), Color(0xFF6D28D9)],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(color: const Color(0xFF8B5CF6).withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 4))
                                ]
                            ),
                            child: const Icon(Icons.card_giftcard_rounded, color: Colors.white, size: 28),
                          ),
                          const HorizontalSpace(width: 16),
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextWidget(text: 'Gift Card', fontWeight: FontWeight.w800, fontSize: 24, textColor: ColorUtils.textPrimary),
                              VerticalSpace(height: 4),
                              TextWidget(text: 'Apply your gift card to this order', fontWeight: FontWeight.w500, fontSize: 13, textColor: ColorUtils.textSecondary),
                            ],
                          ),
                        ],
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close_rounded, color: Color(0xFF4F46E5), size: 20),
                        style: IconButton.styleFrom(
                            backgroundColor: const Color(0xFFEEF2FF),
                            padding: const EdgeInsets.all(8),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50))
                        ),
                      )
                    ],
                  ),
                  const VerticalSpace(height: 24),

                  // Total Amount Banner
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F3FF),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                              color: const Color(0xFFDDD6FE),
                              borderRadius: BorderRadius.circular(12)
                          ),
                          child: const Icon(Icons.account_balance_wallet_rounded, color: Color(0xFF6D28D9), size: 20),
                        ),
                        const HorizontalSpace(width: 14),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const TextWidget(text: 'Total Amount', fontWeight: FontWeight.w600, fontSize: 12, textColor: ColorUtils.textSecondary),
                            const VerticalSpace(height: 4),
                            TextWidget(text: '\$${payableAmount.toStringAsFixed(2)}', fontWeight: FontWeight.w900, fontSize: 20, textColor: const Color(0xFF5B21B6)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const VerticalSpace(height: 24),

                  // Two Column Inputs Row
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Column 1: Identity Code
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const TextWidget(text: 'Enter Email / Code / Name', fontWeight: FontWeight.w700, fontSize: 13, textColor: ColorUtils.textPrimary),
                                const HorizontalSpace(width: 4),
                                TextWidget(text: '*', fontWeight: FontWeight.bold, fontSize: 13, textColor: Colors.red.shade600),
                              ],
                            ),
                            const VerticalSpace(height: 8),
                            TextField(
                              controller: identityController,
                              decoration: InputDecoration(
                                hintText: 'Enter Email / Code / Name',
                                hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 13, fontWeight: FontWeight.w500),
                                prefixIcon: const Icon(Icons.mail_outline_rounded, color: Color(0xFF6D28D9), size: 20),
                                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                                filled: true,
                                fillColor: ColorUtils.surface,
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: BorderSide(color: Colors.grey.shade200, width: 1.5),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: const BorderSide(color: Color(0xFF8B5CF6), width: 1.8),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const HorizontalSpace(width: 20),

                      // Column 2: Pass PIN
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const TextWidget(text: 'Enter Pin', fontWeight: FontWeight.w700, fontSize: 13, textColor: ColorUtils.textPrimary),
                                const HorizontalSpace(width: 4),
                                TextWidget(text: '*', fontWeight: FontWeight.bold, fontSize: 13, textColor: Colors.red.shade600),
                              ],
                            ),
                            const VerticalSpace(height: 8),
                            TextField(
                              controller: pinController,
                              obscureText: true,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              decoration: InputDecoration(
                                hintText: 'Enter Pin',
                                hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 13, fontWeight: FontWeight.w500),
                                prefixIcon: const Icon(Icons.lock_open_rounded, color: Color(0xFF6D28D9), size: 20),
                                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                                filled: true,
                                fillColor: ColorUtils.surface,
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: BorderSide(color: Colors.grey.shade200, width: 1.5),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: const BorderSide(color: Color(0xFF8B5CF6), width: 1.8),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const VerticalSpace(height: 24),

                  // Dashed Separator Divider Row with Gift Node
                  Row(
                    children: [
                      Expanded(child: Divider(color: Colors.grey.shade300, thickness: 1, endIndent: 8)),
                      Icon(Icons.card_giftcard_rounded, color: Colors.grey.shade300, size: 16),
                      Expanded(child: Divider(color: Colors.grey.shade300, thickness: 1, indent: 8)),
                    ],
                  ),
                  const VerticalSpace(height: 24),

                  // Giftcard Balance Banner Bottom row
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                    decoration: BoxDecoration(
                        color: const Color(0xFFF0FDF4),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFFDCFCE7))
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: Colors.white,
                          child: Icon(Icons.account_balance_wallet_outlined, color: Colors.green.shade600, size: 20),
                        ),
                        const HorizontalSpace(width: 14),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextWidget(text: 'Giftcard Balance', fontWeight: FontWeight.bold, fontSize: 13, textColor: Colors.green.shade800),
                            const VerticalSpace(height: 2),
                            const TextWidget(text: '\$0.00', fontWeight: FontWeight.w900, fontSize: 20, textColor: ColorUtils.textPrimary),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const VerticalSpace(height: 28),

                  // Submit Action button Block
                  Center(
                    child: SizedBox(
                      width: 240,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          final String identity = identityController.text.trim();
                          final String pin = pinController.text.trim();

                          if (identity.isEmpty || pin.isEmpty) {
                            showDialog(
                              context: context,
                              builder: (context) => const ErrorDialog(
                                alertName: "Validation Error",
                                alertMessage: "Please enter both Email / Code / Name and your PIN number.",
                              ),
                            );
                            return;
                          }

                          Navigator.pop(context); // Close Gift Card dialog Node
                          controller.setUseGiftCard(true); // Turn switch on
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          backgroundColor: const Color(0xFF10B981),
                          elevation: 0,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        icon: const Icon(Icons.add_rounded, color: ColorUtils.surface, size: 22),
                        label: const TextWidget(text: 'Check', fontWeight: FontWeight.w800, fontSize: 15, textColor: ColorUtils.surface),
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

  Widget _buildPaymentTab(String label, IconData icon, PayNowDialogController controller) {
    bool isSelected = controller.selectedPaymentMethod == label;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: InkWell(
        onTap: () {
          if (label == "OTHER") {
            _showOtherPaymentDialog();
          } else {
            controller.setSelectedPaymentMethod(label);
            Provider.of<HoldCustomerDetailsBeforePayNowController>(context, listen: false)
                .setPaymentMethod(label);
          }
        },
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? ColorUtils.surface : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            boxShadow: isSelected ? [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 4, offset: const Offset(0, 2))] : [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: isSelected ? ColorUtils.primary : Colors.grey.shade500, size: 18),
              const HorizontalSpace(width: 6),
              ///
              TextWidget(
                text: label,
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                fontSize: 12,
                textColor: isSelected ? ColorUtils.primary : Colors.grey.shade600,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChip(String text, bool state, Function(bool) onChanged) {
    return InkWell(
      onTap: () => onChanged(!state),
      borderRadius: BorderRadius.circular(30),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
            color: state ? ColorUtils.primaryLight : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: state ? ColorUtils.primary : Colors.grey.shade300)
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (state) ...[
              const Icon(Icons.check_rounded, size: 14, color: ColorUtils.primary),
              const HorizontalSpace(width: 6)
            ],
            TextWidget(text: text, fontWeight: FontWeight.w700, fontSize: 12, textColor: state ? ColorUtils.primary : Colors.grey.shade600),
          ],
        ),
      ),
    );
  }

  Widget _buildDenominationButton(String amount, Function(String) onTapCallback) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: OutlinedButton(
          onPressed: () => onTapCallback(amount),
          style: OutlinedButton.styleFrom(
            elevation: 0,
            padding: const EdgeInsets.symmetric(vertical: 14),
            side: BorderSide(color: Colors.grey.shade200, width: 1.2),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            backgroundColor: ColorUtils.surface,
          ),
          child: TextWidget(text: amount, fontWeight: FontWeight.w800, fontSize: 14, textColor: ColorUtils.primary),
        ),
      ),
    );
  }






  

  void _showOtherPaymentDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        elevation: 0,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        backgroundColor: ColorUtils.surface,
        insetPadding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
        child: Consumer2<PayNowDialogController, CartAllItemsTotalPriceController>(
          builder: (context, payNowController, cartController, _) {
            double payableAmount = cartController.payableAmount;
            int paymentCount = payNowController.splitPaymentCount;
            List<String> rowPaymentMethods = payNowController.rowPaymentMethods;

            return Container(
              constraints: const BoxConstraints(maxWidth: 620),
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Sleek Modern Header Block
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFEEF2FF), Color(0xFFE0E7FF)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(Icons.call_split_rounded, color: Color(0xFF4F46E5), size: 24),
                          ),
                          const HorizontalSpace(width: 16),
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextWidget(text: 'Split Payment', fontWeight: FontWeight.w800, fontSize: 22, textColor: ColorUtils.textPrimary),
                              VerticalSpace(height: 4),
                              TextWidget(text: 'Divide balances across external channels', fontWeight: FontWeight.w500, fontSize: 13, textColor: ColorUtils.textSecondary),
                            ],
                          ),
                        ],
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close_rounded, color: ColorUtils.textSecondary, size: 20),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.grey.shade100,
                          padding: const EdgeInsets.all(8),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                        ),
                      )
                    ],
                  ),
                  const VerticalSpace(height: 24),

                  // 2. Focused Total Amount Display Card
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFF9FAFB), Color(0xFFF3F4F6)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.layers_outlined, color: Colors.grey.shade600, size: 20),
                            const HorizontalSpace(width: 10),
                            const TextWidget(text: 'Required Total Balance', fontWeight: FontWeight.w600, fontSize: 14, textColor: ColorUtils.textSecondary),
                          ],
                        ),
                        TextWidget(text: '\$ ${payableAmount.toStringAsFixed(2)}', fontWeight: FontWeight.w900, fontSize: 22, textColor: ColorUtils.textPrimary),
                      ],
                    ),
                  ),
                  const VerticalSpace(height: 24),

                  // 3. Operational Controller Header Bar
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const TextWidget(
                        text: 'Configure Multi-Payment Nodes',
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        textColor: ColorUtils.textPrimary,
                      ),
                      // Elegant Counter Block
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          border: Border.all(color: Colors.grey.shade200),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                              icon: Icon(Icons.remove_rounded, size: 16, color: paymentCount > 1 ? Colors.black87 : Colors.grey.shade300),
                              onPressed: () {
                                if (paymentCount > 1) {
                                  payNowController.decreaseSplitCount();
                                }
                              },
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              child: TextWidget(
                                text: '$paymentCount',
                                fontWeight: FontWeight.w800,
                                fontSize: 14,
                                textColor: ColorUtils.textPrimary,
                              ),
                            ),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                              icon: Icon(Icons.add_rounded, size: 16, color: Colors.black87),
                              onPressed: () {
                                payNowController.addSplitRow();
                              },
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  const VerticalSpace(height: 14),

                  // 4. Clean Dynamic List Array Layer
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 240),
                    child: SingleChildScrollView(
                      child: Container(
                        decoration: BoxDecoration(
                          color: ColorUtils.surface,
                          border: Border.all(color: Colors.grey.shade200),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: ListView.separated(
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: paymentCount,
                          separatorBuilder: (context, index) => Divider(height: 1, color: Colors.grey.shade100),
                          itemBuilder: (context, index) {
                            return Container(
                              height: 56,
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 5,
                                    child: DropdownButtonHideUnderline(
                                      child: DropdownButton<String>(
                                        isExpanded: true,
                                        // Bind directly to the current item index inside the localized tracker array
                                        value: rowPaymentMethods[index],
                                        dropdownColor: ColorUtils.surface,
                                        borderRadius: BorderRadius.circular(12),
                                        icon: Icon(Icons.keyboard_arrow_down_rounded, color: Colors.grey.shade400, size: 18),
                                        elevation: 3,
                                        items: ['Cash', 'Card', 'Tyro', 'Tap To Pay', 'ANZ'].map((String method) {
                                          return DropdownMenuItem<String>(
                                            value: method,
                                            child: Row(
                                              children: [
                                                CircleAvatar(
                                                  radius: 14,
                                                  backgroundColor: _getPaymentIconColor(method).withOpacity(0.1),
                                                  child: Icon(
                                                    _getPaymentIcon(method),
                                                    size: 14,
                                                    color: _getPaymentIconColor(method),
                                                  ),
                                                ),
                                                const HorizontalSpace(width: 12),
                                                TextWidget(
                                                  text: method,
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 14,
                                                  textColor: ColorUtils.textPrimary,
                                                ),
                                              ],
                                            ),
                                          );
                                        }).toList(),
                                        onChanged: (String? newValue) {
                                          if (newValue != null) {
                                            payNowController.updateRowPaymentMethod(index, newValue);
                                          }
                                        },
                                      ),
                                    ),
                                  ),
                                  VerticalDivider(color: Colors.grey.shade200, width: 32, indent: 12, endIndent: 12),

                                  // Center Balanced Split Indicator
                                  Expanded(
                                    flex: 4,
                                    child: Container(
                                      alignment: Alignment.centerRight,
                                      padding: const EdgeInsets.only(right: 8),
                                      child: TextWidget(
                                        text: '\$${(payableAmount / paymentCount).toStringAsFixed(2)}',
                                        fontWeight: FontWeight.w700,
                                        fontSize: 15,
                                        textColor: ColorUtils.primary,
                                      ),
                                    ),
                                  ),
                                  VerticalDivider(color: Colors.grey.shade200, width: 32, indent: 12, endIndent: 12),

                                  // Right Node Dismissal Row Anchor
                                  InkWell(
                                    borderRadius: BorderRadius.circular(8),
                                    onTap: () {
                                      if (paymentCount > 1) {
                                        payNowController.removeSplitRow(index);
                                      }
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: Colors.red.shade50,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(Icons.delete_outline_rounded, color: Colors.red.shade600, size: 16),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  const VerticalSpace(height: 28),

                  // 5. Centered Execution Trigger Action Button Block
                  Center(
                    child: SizedBox(
                      width: 200,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          double splitAmount = payableAmount / paymentCount;
                          List<Map<String, dynamic>> multiSplits = [];
                          List<String> summaryParts = [];

                          for (String method in rowPaymentMethods) {
                            multiSplits.add({
                              'value': splitAmount,
                              'qty': 1,
                              'amount': splitAmount,
                              'method': method,
                            });
                            summaryParts.add("$method \$${splitAmount.toStringAsFixed(2)}");
                          }

                          String summaryText = summaryParts.join(", ");
                          payNowController.updateFromSplitPayment(multiSplits, summaryText);
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF10B981),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          elevation: 0,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        icon: const Icon(Icons.check_rounded, color: ColorUtils.surface, size: 18),
                        label: const TextWidget(text: 'Done', fontWeight: FontWeight.w800, fontSize: 14, textColor: ColorUtils.surface),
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

  IconData _getPaymentIcon(String method) {
    switch (method) {
      case 'Cash':
        return Icons.wallet_rounded;
      case 'Card':
        return Icons.credit_card_rounded;
      case 'Tyro':
        return Icons.contactless_rounded;
      case 'Tap To Pay':
        return Icons.nest_cam_wired_stand_rounded;
      case 'ANZ':
        return Icons.account_balance_rounded;
      default:
        return Icons.payments_outlined;
    }
  }

  Color _getPaymentIconColor(String method) {
    switch (method) {
      case 'Cash':
        return Colors.blue.shade600;
      case 'Card':
        return Colors.purple.shade600;
      case 'Tyro':
        return Colors.orange.shade600;
      case 'Tap To Pay':
        return Colors.green.shade600;
      case 'ANZ':
        return const Color(0xFF0074A4); // Classic ANZ Blue
      default:
        return Colors.grey.shade600;
    }
  }

}