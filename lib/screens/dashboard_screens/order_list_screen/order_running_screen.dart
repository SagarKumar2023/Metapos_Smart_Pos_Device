import 'package:flutter/material.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/text_widget.dart';

class OrderRunningScreen extends StatefulWidget {
  final bool isCollapsed;
  const OrderRunningScreen({super.key, this.isCollapsed = false});

  @override
  State<OrderRunningScreen> createState() => _OrderRunningScreenState();
}

class _OrderRunningScreenState extends State<OrderRunningScreen> {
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
              child: ListView.builder(
                itemCount: 8,
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  return _buildOrderRow(
                    id: "P-${1000 + index}",
                    date: "12 Oct 2023",
                    time: "10:45 AM",
                    customer: "Alex Johnson",
                    platform: "Mobile App",
                    type: "Dine In",
                    table: "T-04",
                    total: "\$ 45.00",
                    payment: "Paid",
                    method: "Credit Card",
                    status: "Preparing",
                    statusColor: ColorUtils.primary,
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
  }) {
    return Container(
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
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: ColorUtils.primary.withOpacity(0.1),
                ),
                width: 35,
                height: 35,
                child: Icon(Icons.print, color: ColorUtils.primary, size: 18),
              ),
            ),
          ),
        ],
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
