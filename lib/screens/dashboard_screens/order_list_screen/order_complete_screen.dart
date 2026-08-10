import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:metapos_mini/utils/Hive_utils/HiveBoxes.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/order_details_hive_model_for_order_list/order_details_hive_model_for_order_list.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/text_widget.dart';

class OrderCompleteScreen extends StatefulWidget {
  final bool isCollapsed;
  final Function(OrderListHiveModel) onOrderTap;
  const OrderCompleteScreen({super.key, this.isCollapsed = false, required this.onOrderTap});

  @override
  State<OrderCompleteScreen> createState() => _OrderCompleteScreenState();
}

class _OrderCompleteScreenState extends State<OrderCompleteScreen> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SizedBox(
        width: widget.isCollapsed ? 1400 : 1200,
        child: Column(
          children: [
            // TABLE HEADER
            Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(bottom: BorderSide(color: ColorUtils.grey100, width: 1.5)),
              ),
              child: Row(
                children: [
                  _buildHeaderCell("ID", 0.8, isCentered: true),
                  _buildHeaderCell("DATE", 1.2, isCentered: true),
                  _buildHeaderCell("TIME", 1, isCentered: true),
                  _buildHeaderCell("CUSTOMER", 1.8, isCentered: true),
                  _buildHeaderCell("PLATFORM", 1.2, isCentered: true),
                  _buildHeaderCell("TYPE", 1, isCentered: true, showIcon: false),
                  _buildHeaderCell("TABLE", 0.8, isCentered: true, showIcon: false),
                  _buildHeaderCell("TOTAL", 1, isCentered: true),
                  _buildHeaderCell("PAYMENT", 1.2, isCentered: true, showIcon: false),
                  _buildHeaderCell("METHOD", 1.2, isCentered: true, showIcon: false),
                  _buildHeaderCell("STATUS", 1.5, isCentered: true, showIcon: false),
                  SizedBox(
                    width: 80,
                    child: TextWidget(
                      text: "ACTION",
                      textAlign: TextAlign.center,
                      fontWeight: FontWeight.w700,
                      fontSize: widget.isCollapsed ? 12 : 11,
                      textColor: ColorUtils.textSecondary,
                      letterSpacing: 1.1,
                    ),
                  ),
                ],
              ),
            ),
            // TABLE CONTENT
            Expanded(
              child: ValueListenableBuilder(
                valueListenable: HiveBoxes.orderListDB().listenable(),
                builder: (context, Box<OrderListHiveModel> box, _) {
                  final orders = box.values.toList().reversed.toList();

                  if (orders.isEmpty) {
                    return const Center(
                      child: TextWidget(
                        text: "No completed orders found",
                        textColor: ColorUtils.textSecondary,
                        fontSize: 14,
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: orders.length,
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      final order = orders[index];
                      return _buildOrderRow(
                        id: order.orderId,
                        date: order.orderDate,
                        time: order.orderTime,
                        customer: order.orderCustomerName,
                        platform: order.orderPlatform,
                        type: order.orderType,
                        table: "T-1", // Placeholder
                        total: "\$ ${order.totalPayable.toStringAsFixed(2)}",
                        payment: "Paid",
                        method: order.paymentMethod,
                        status: "Completed",
                        statusColor: ColorUtils.success,
                        actionOnTap: () {
                          // Action logic like printing
                        },
                        itemOnTap: () {
                          widget.onOrderTap(order);
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCell(String title, double flex, {bool isCentered = false, bool showIcon = true}) {
    return Expanded(
      flex: (flex * 10).toInt(),
      child: Row(
        mainAxisAlignment: isCentered ? MainAxisAlignment.center : MainAxisAlignment.start,
        children: [
          Flexible(
            child: TextWidget(
              text: title,
              overflow: TextOverflow.ellipsis,
              textAlign: isCentered ? TextAlign.center : TextAlign.start,
              textColor: ColorUtils.textSecondary,
              fontSize: widget.isCollapsed ? 12 : 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.1,
            ),
          ),
          if (showIcon) ...[
            const HorizontalSpace(width: 4),
            Icon(Icons.unfold_more_rounded, size: 14, color: ColorUtils.grey300),
          ],
        ],
      ),
    );
  }

  Widget _buildOrderRow({
    required String id,
    required String date,
    required String time,
    required String customer,
    required String platform,
    required String type,
    required String table,
    required String total,
    required String payment,
    required String method,
    required String status,
    required Color statusColor,
    final VoidCallback? actionOnTap,
    final VoidCallback? itemOnTap,
  }) {
    return InkWell(
      onTap: itemOnTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: ColorUtils.grey100, width: 1)),
        ),
        child: Row(
          children: [
            _buildCell(id, 0.8, isBold: true, isCentered: true),
            _buildCell(date, 1.2, isCentered: true),
            _buildCell(time, 1, isCentered: true),
            _buildCell(customer, 1.8, isBold: true, isCentered: true),
            _buildCell(platform, 1.2, isCentered: true),
            _buildCell(type, 1, isCentered: true),
            _buildCell(table, 0.8, isBold: true, isCentered: true),
            _buildCell(total, 1, color: ColorUtils.textPrimary, isBold: true, isCentered: true),
            _buildCell(payment, 1.2, color: ColorUtils.success, isBold: true, isCentered: true),
            _buildCell(method, 1.2, isCentered: true),
            _buildStatusCell(status, statusColor, 1.5),
            SizedBox(
              width: 80,
              child: Center(
                child: InkWell(
                  onTap: actionOnTap,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: ColorUtils.primary.withOpacity(0.1),
                    ),
                    width: 35,
                    height: 35,
                    child: const Icon(Icons.print, color: ColorUtils.primary, size: 18),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCell(String text, double flex, {Color? color, bool isBold = false, bool isCentered = false}) {
    return Expanded(
      flex: (flex * 10).toInt(),
      child: TextWidget(
        text: text,
        textAlign: isCentered ? TextAlign.center : TextAlign.start,
        textColor: color ?? ColorUtils.textPrimary,
        fontSize: 13,
        fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
      ),
    );
  }

  Widget _buildStatusCell(String status, Color color, double flex) {
    return Expanded(
      flex: (flex * 10).toInt(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: color.withOpacity(0.2)),
            ),
            child: TextWidget(
              text: status,
              textColor: color,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
