import 'package:flutter/material.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/add_extras_hive_model_for_cart/add_extras_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/deal_hive_model_for_cart/deal_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/halfNHalf_hive_model_for_cart/halfNHalf_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/order_details_hive_model_for_order_list/order_details_hive_model_for_order_list.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/otherData_hive_model_for_cart/otherData_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/specialDeal_hive_model_for_cart/specialDeal_hive_model_for_cart.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/text_widget.dart';

class OrderDetailsScreen extends StatefulWidget {
  final bool isCollapsed;
  final OrderListHiveModel order;
  final VoidCallback onBack;

  const OrderDetailsScreen({
    super.key,
    this.isCollapsed = false,
    required this.order,
    required this.onBack,
  });

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    double screenWidth = widget.isCollapsed ? 1400 : 1200;

    return Container(
      width: screenWidth,
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ================= 1. CLEAN NAVIGATION & TITLE =================
          _buildBackAndTitle(),
          const VerticalSpace(height: 32),

          // ================= 2. ORDER INSIGHT BAR (Horizontal Summary) =================
          _buildOrderInsightBar(),
          const VerticalSpace(height: 32),

          // ================= 3. CONTENT AREA =================
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- PRODUCT LEDGER (The Table) ---
                Expanded(
                  flex: 7,
                  child: _buildProductLedger(),
                ),
                const HorizontalSpace(width: 32),

                // --- TRANSACTION CONTEXT (Sidebar) ---
                Expanded(
                  flex: 3,
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: _buildTransactionContext(),
                  ),
                ),
              ],
            ),
          ),

          // ================= 4. GLOBAL ACTION DOCK =================
          const VerticalSpace(height: 32),
          _buildGlobalActionDock(),
        ],
      ),
    );
  }

  Widget _buildBackAndTitle() {
    return Row(
      children: [
        Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          child: InkWell(
            onTap: widget.onBack,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: ColorUtils.border),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
            ),
          ),
        ),
        const HorizontalSpace(width: 24),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextWidget(
              text: "Transaction #${widget.order.orderId}",
              fontSize: 24,
              fontWeight: FontWeight.w900,
              textColor: ColorUtils.textPrimary,
            ),
            const VerticalSpace(height: 4),
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(color: ColorUtils.success, shape: BoxShape.circle),
                ),
                const HorizontalSpace(width: 8),
                TextWidget(
                  text: "Payment Successful • ${widget.order.orderDate} at ${widget.order.orderTime}",
                  fontSize: 14,
                  textColor: ColorUtils.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),
          ],
        ),
        const Spacer(),
        _buildMinimalAction(Icons.print_outlined, "Print Invoice"),
        const HorizontalSpace(width: 12),
        _buildMinimalAction(Icons.share_outlined, "Share Record"),
      ],
    );
  }

  Widget _buildMinimalAction(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ColorUtils.border),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: ColorUtils.textPrimary),
          const HorizontalSpace(width: 10),
          TextWidget(text: label, fontSize: 13, fontWeight: FontWeight.w700),
        ],
      ),
    );
  }

  Widget _buildOrderInsightBar() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: ColorUtils.border.withOpacity(0.5)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildInsightItem("Total Amount", "\$${widget.order.totalPayable.toStringAsFixed(2)}", ColorUtils.primary),
          _buildInsightDivider(),
          _buildInsightItem("Order Type", widget.order.orderType, ColorUtils.textPrimary),
          _buildInsightDivider(),
          _buildInsightItem("Payment", widget.order.paymentMethod, ColorUtils.textPrimary),
          _buildInsightDivider(),
          _buildInsightItem("Customer", widget.order.orderCustomerName, ColorUtils.textPrimary),
        ],
      ),
    );
  }

  Widget _buildInsightItem(String label, String value, Color valueColor) {
    return Column(
      children: [
        TextWidget(text: label, fontSize: 12, textColor: ColorUtils.textSecondary, fontWeight: FontWeight.w600, letterSpacing: 0.5),
        const VerticalSpace(height: 8),
        TextWidget(text: value, fontSize: 18, fontWeight: FontWeight.w900, textColor: valueColor),
      ],
    );
  }

  Widget _buildInsightDivider() {
    return Container(width: 1, height: 40, color: ColorUtils.border);
  }

  Widget _buildProductLedger() {
    final List<dynamic> items = [
      ...widget.order.otherItems,
      ...widget.order.extrasItems,
      ...widget.order.dealItems,
      ...widget.order.specialDealItems,
      ...widget.order.halfNHalfItems,
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: ColorUtils.border.withOpacity(0.5)),
      ),
      child: Column(
        children: [
          // Ledger Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
            decoration: BoxDecoration(
              color: ColorUtils.grey50,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Row(
              children: [
                Expanded(flex: 4, child: _buildLedgerHeadText("ITEM DESCRIPTION")),
                Expanded(flex: 1, child: _buildLedgerHeadText("QTY", TextAlign.center)),
                Expanded(flex: 2, child: _buildLedgerHeadText("UNIT PRICE", TextAlign.right)),
                Expanded(flex: 2, child: _buildLedgerHeadText("TOTAL", TextAlign.right)),
              ],
            ),
          ),
          // Ledger Rows
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 8),
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final item = items[index];
                String name = "";
                String qty = "1";
                String priceStr = "0.00";
                
                if (item is OtherDataHiveModelForCart) {
                  name = item.itemName;
                  qty = item.addAndEditItemCount ?? "1";
                  priceStr = item.totalPrice;
                } else if (item is AddExtrasHiveModelForCart) {
                  name = item.description;
                  qty = item.addAndEditItemCount ?? "1";
                  priceStr = item.price.toString();
                } else if (item is DealHiveModelForCart) {
                  name = item.dealName;
                  qty = item.addAndEditItemCount ?? "1";
                  priceStr = item.dealPrice;
                } else if (item is SpecialDealHiveModelForCart) {
                  name = item.dealName;
                  qty = item.addAndEditItemCount ?? "1";
                  priceStr = item.dealPrice;
                } else if (item is HalfNHalfModelForCart) {
                  name = item.productName;
                  qty = item.addAndEditItemCount ?? "1";
                  priceStr = item.totalPrice;
                }

                double total = double.tryParse(priceStr) ?? 0.0;
                int q = int.tryParse(qty) ?? 1;
                double unit = total / (q == 0 ? 1 : q);

                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 4,
                        child: TextWidget(text: name, fontSize: 16, fontWeight: FontWeight.w700),
                      ),
                      Expanded(
                        flex: 1,
                        child: TextWidget(text: "x$qty", fontSize: 15, fontWeight: FontWeight.w600, textColor: ColorUtils.textSecondary, textAlign: TextAlign.center),
                      ),
                      Expanded(
                        flex: 2,
                        child: TextWidget(text: "\$${unit.toStringAsFixed(2)}", fontSize: 15, fontWeight: FontWeight.w600, textColor: ColorUtils.textSecondary, textAlign: TextAlign.right),
                      ),
                      Expanded(
                        flex: 2,
                        child: TextWidget(text: "\$${total.toStringAsFixed(2)}", fontSize: 16, fontWeight: FontWeight.w900, textColor: ColorUtils.textPrimary, textAlign: TextAlign.right),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLedgerHeadText(String text, [TextAlign align = TextAlign.left]) {
    return TextWidget(
      text: text,
      fontSize: 11,
      fontWeight: FontWeight.w900,
      textColor: ColorUtils.textSecondary,
      letterSpacing: 1.2,
      textAlign: align,
    );
  }

  Widget _buildTransactionContext() {
    return Column(
      children: [
        // BILLING SUMMARY CARD
        Container(
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: ColorUtils.textPrimary,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(color: ColorUtils.textPrimary.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10)),
            ],
          ),
          child: Column(
            children: [
              _buildBillRow("Subtotal", widget.order.subtotal, Colors.white70),
              _buildBillRow("Tax / Fees", widget.order.posSurcharge, Colors.white70),
              _buildBillRow("Discounts", -widget.order.discountAmount, ColorUtils.error),
              const VerticalSpace(height: 20),
              const Divider(color: Colors.white10),
              const VerticalSpace(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const TextWidget(text: "Amount Paid", fontSize: 16, fontWeight: FontWeight.w600, textColor: Colors.white),
                  TextWidget(text: "\$${widget.order.totalPayable.toStringAsFixed(2)}", fontSize: 28, fontWeight: FontWeight.w900, textColor: ColorUtils.success),
                ],
              ),
            ],
          ),
        ),
        const VerticalSpace(height: 24),
        // CUSTOMER CARD
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: ColorUtils.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const TextWidget(text: "Customer Details", fontSize: 14, fontWeight: FontWeight.w800, textColor: ColorUtils.textSecondary),
              const VerticalSpace(height: 20),
              Row(
                children: [
                  const CircleAvatar(radius: 20, backgroundColor: ColorUtils.grey100, child: Icon(Icons.person_outline, size: 20, color: ColorUtils.textPrimary)),
                  const HorizontalSpace(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextWidget(text: widget.order.orderCustomerName, fontSize: 16, fontWeight: FontWeight.w800),
                        TextWidget(text: widget.order.selectedIndividual?.phone ?? widget.order.selectedBusiness?.phone ?? "No phone", fontSize: 12, textColor: ColorUtils.textSecondary),
                      ],
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBillRow(String label, double value, Color textColor) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextWidget(text: label, fontSize: 14, textColor: Colors.white60, fontWeight: FontWeight.w500),
          TextWidget(text: "${value < 0 ? '-' : ''}\$${value.abs().toStringAsFixed(2)}", fontSize: 14, fontWeight: FontWeight.w700, textColor: textColor),
        ],
      ),
    );
  }

  Widget _buildGlobalActionDock() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorUtils.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 24),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 0,
            ),
            child: const TextWidget(text: "REPEAT ORDER", fontSize: 15, fontWeight: FontWeight.w900, textColor: Colors.white, letterSpacing: 1.0),
          ),
        ),
        const HorizontalSpace(width: 24),
        Container(
          height: 72,
          decoration: BoxDecoration(
            color: ColorUtils.error.withOpacity(0.08),
            borderRadius: BorderRadius.circular(16),
          ),
          child: TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 32)),
            child: const TextWidget(text: "REFUND / VOID", fontSize: 14, fontWeight: FontWeight.w800, textColor: ColorUtils.error),
          ),
        ),
      ],
    );
  }
}
