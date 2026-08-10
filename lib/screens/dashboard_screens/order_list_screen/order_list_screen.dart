import 'package:flutter/material.dart';
import 'package:metapos_mini/screens/dashboard_screens/order_list_screen/order_cancel_screen.dart';
import 'package:metapos_mini/screens/dashboard_screens/order_list_screen/order_complete_screen.dart';
import 'package:metapos_mini/screens/dashboard_screens/order_list_screen/order_details_screen.dart';
import 'package:metapos_mini/screens/dashboard_screens/order_list_screen/order_running_screen.dart';
import 'package:metapos_mini/utils/Hive_utils/hive_models/order_details_hive_model_for_order_list/order_details_hive_model_for_order_list.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/image_utils.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/textfield_widget.dart';

class OrderListScreen extends StatefulWidget {
  final bool isCollapsed;
  const OrderListScreen({super.key, this.isCollapsed = false});

  @override
  State<OrderListScreen> createState() => _OrderListScreenState();
}

class _OrderListScreenState extends State<OrderListScreen> {
  String selectedStatus = 'Running';
  String selectedOrderType = 'All Orders';
  final searchController = TextEditingController();
  OrderListHiveModel? _selectedOrder;

  @override
  Widget build(BuildContext context) {
    if (_selectedOrder != null) {
      return OrderDetailsScreen(
        isCollapsed: widget.isCollapsed,
        order: _selectedOrder!,
        onBack: () {
          setState(() {
            _selectedOrder = null;
          });
        },
      );
    }

    return Container(
      //color: ColorUtils.background,
      padding: EdgeInsets.all(widget.isCollapsed ? 24 : 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ==========================================
          // PREMIUM HEADER: STATUS METRICS & ACTIONS
          // ==========================================
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildMetricFilter("Running", "12", const Color(0xFF6366F1), selectedStatus == "Running"),
              HorizontalSpace(width: widget.isCollapsed ? 16 : 10),
              _buildMetricFilter("Completed", "148", ColorUtils.success, selectedStatus == "Completed"),
              HorizontalSpace(width: widget.isCollapsed ? 16 : 10),
              _buildMetricFilter("Canceled", "03", ColorUtils.error, selectedStatus == "Canceled"),
              const HorizontalSpace(width: 24),
              
              // EXPANDABLE SEARCH BAR
              Expanded(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  height: widget.isCollapsed ? 54 : 44,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.03),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: TextFieldWidget(
                    controller: searchController,
                    borderRadius: 12,
                    hintText: "Search...",
                    fillColor: Colors.white,
                    enableBorderColor: Colors.transparent,
                    focusBorderColor: const Color(0xFF6366F1).withOpacity(0.5),
                    preFixIcon: UnconstrainedBox(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 14.0),
                        child: Icon(Icons.search_rounded, color: ColorUtils.grey400, size: widget.isCollapsed ? 22 : 20),
                      ),
                    ),
                    suffixIcon: UnconstrainedBox(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: InkWell(
                          onTap: (){
                            searchController.clear();
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                             // color: ColorUtils.grey100,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Image(image: AssetImage(ImageUtils.closeIcon),height: 20,)
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              HorizontalSpace(width: widget.isCollapsed ? 16 : 10),
              _buildActionButton(Icons.calendar_today_rounded, "Filter Date"),
              HorizontalSpace(width: widget.isCollapsed ? 12 : 8),
              _buildActionButton(Icons.archive_outlined, null),
            ],
          ),
          VerticalSpace(height: widget.isCollapsed ? 32 : 20),

          // ==========================================
          // MODERN TABLE SECTION (SCROLLABLE)
          // ==========================================
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: _buildSelectedContent(),
              ),
            ),
          ),
          VerticalSpace(height: widget.isCollapsed ? 24 : 16),

          // ==========================================
          // MODERN FOOTER: PAGINATION & CATEGORIES
          // ==========================================
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Pill Style Category Switches
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: ColorUtils.grey100),
                ),
                child: Row(
                  children: [
                    _buildFooterPill("All Orders", selectedOrderType == "All Orders"),
                    _buildFooterPill("Walk In", selectedOrderType == "Walk In"),
                    _buildFooterPill("Take Away", selectedOrderType == "Take Away"),
                    _buildFooterPill("Online", selectedOrderType == "Online"),
                  ],
                ),
              ),
              
              // Modern Pagination Controls
              Row(
                children: [
                  _buildPageArrow(Icons.chevron_left_rounded, false),
                  const HorizontalSpace(width: 12),
                  Text("Page 1 of 24", 
                    style: TextStyle(
                      color: ColorUtils.textSecondary, 
                      fontWeight: FontWeight.w600,
                      fontSize: widget.isCollapsed ? 14 : 13,
                    ),
                  ),
                  const HorizontalSpace(width: 12),
                  _buildPageArrow(Icons.chevron_right_rounded, true),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedContent() {
    switch (selectedStatus) {
      case 'Running':
        return OrderRunningScreen(isCollapsed: widget.isCollapsed);
      case 'Completed':
        return OrderCompleteScreen(
          isCollapsed: widget.isCollapsed,
          onOrderTap: (order) {
            setState(() {
              _selectedOrder = order;
            });
          },
        );
      case 'Canceled':
        return OrderCancelScreen(isCollapsed: widget.isCollapsed);
      default:
        return OrderRunningScreen(isCollapsed: widget.isCollapsed);
    }
  }

  // ==========================================
  // MODERN SUB-WIDGET BUILDERS
  // ==========================================

  Widget _buildMetricFilter(String label, String count, Color accent, bool isActive) {
    return InkWell(
      onTap: () {
        setState(() {
          selectedStatus = label;
        });
      },
      borderRadius: BorderRadius.circular(14),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(
          horizontal: widget.isCollapsed ? 20 : 16, 
          vertical: widget.isCollapsed ? 14 : 10
        ),
        decoration: BoxDecoration(
          color: isActive ? accent : Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            if (isActive) 
              BoxShadow(color: accent.withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 4)),
            if (!isActive)
              BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4, offset: const Offset(0, 2)),
          ],
          border: Border.all(color: isActive ? Colors.transparent : ColorUtils.grey100),
        ),
        child: Row(
          children: [
            Text(label, 
              style: TextStyle(
                color: isActive ? Colors.white : ColorUtils.textPrimary,
                fontWeight: FontWeight.w700,
                fontSize: widget.isCollapsed ? 15 : 13,
              ),
            ),
            const HorizontalSpace(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: isActive ? Colors.white.withOpacity(0.2) : accent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(count, 
                style: TextStyle(
                  color: isActive ? Colors.white : accent,
                  fontWeight: FontWeight.w800,
                  fontSize: widget.isCollapsed ? 13 : 11,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String? label) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: label != null ? 16 : 12, 
        vertical: 12
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ColorUtils.grey100),
      ),
      child: Row(
        children: [
          Icon(icon, color: ColorUtils.textPrimary, size: widget.isCollapsed ? 20 : 18),
          if (label != null) ...[
            const HorizontalSpace(width: 8),
            Text(label, 
              style: TextStyle(
                color: ColorUtils.textPrimary, 
                fontWeight: FontWeight.w600,
                fontSize: widget.isCollapsed ? 13 : 12,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildFooterPill(String title, bool isSelected) {
    return InkWell(
      onTap: () {
        setState(() {
          selectedOrderType = title;
        });
      },
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: widget.isCollapsed ? 24 : 16, 
          vertical: widget.isCollapsed ? 12 : 10
        ),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF6366F1) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(title, 
          style: TextStyle(
            color: isSelected ? Colors.white : ColorUtils.textSecondary,
            fontWeight: FontWeight.w700,
            fontSize: widget.isCollapsed ? 14 : 12,
          ),
        ),
      ),
    );
  }

  Widget _buildPageArrow(IconData icon, bool enabled) {
    return InkWell(
      onTap: enabled ? () {} : null,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: ColorUtils.grey100),
        ),
        child: Icon(icon, color: enabled ? ColorUtils.textPrimary : ColorUtils.grey300, size: 20),
      ),
    );
  }
}