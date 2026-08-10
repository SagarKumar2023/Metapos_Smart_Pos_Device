import 'package:flutter/material.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/image_utils.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/text_widget.dart';
import 'package:metapos_mini/widgets/textfield_widget.dart';

class OrderListScreen extends StatelessWidget {
  final bool isCollapsed;
  const OrderListScreen({super.key, this.isCollapsed = false});

  @override
  Widget build(BuildContext context) {
    final searchController = TextEditingController();

    return Container(
      color: ColorUtils.background,
      padding: EdgeInsets.all(isCollapsed ? 16 : 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ==========================================
          // TOP ROW: Status Metrics, Search, Date Picker
          // ==========================================
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildStatusTab("Running", ImageUtils.orderRunningIcon, const Color(0xFF4F46E5), Colors.white, true),
              HorizontalSpace(width: isCollapsed ? 16 : 10),
              _buildStatusTab("Completed",ImageUtils.checkIcon, ColorUtils.success, ColorUtils.textPrimary, false),
              HorizontalSpace(width: isCollapsed ? 16 : 10),
              _buildStatusTab("Canceled",ImageUtils.closeIcon, ColorUtils.error, ColorUtils.textPrimary, false),
              HorizontalSpace(width: isCollapsed ? 16 : 10),
              Expanded(
                child: Padding(
                  padding:  EdgeInsets.only(top:isCollapsed ? 7 : 0 ),
                  child: SizedBox(
                    height: isCollapsed ? 55 : 41,
                    child: TextFieldWidget(
                      controller: searchController,
                      borderRadius: 8,
                      hintText: "Search here...",
                      fillColor: ColorUtils.surface,
                      preFixIcon: UnconstrainedBox(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 12.0),
                          child: Icon(Icons.search, color: ColorUtils.grey400, size: isCollapsed ? 20 : 18),
                        ),
                      ),
                      // suffixIcon: Padding(
                      //   padding: const EdgeInsets.all(8.0),
                      //   child: Image(image: AssetImage(ImageUtils.closeIcon),height: 16,color: ColorUtils.textPrimary,),
                      // ),
                      suffixIcon: UnconstrainedBox(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: ColorUtils.grey100,
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(color: ColorUtils.grey300),
                            ),
                            child: Icon(Icons.close, color: ColorUtils.error, size: isCollapsed ? 18 : 16),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              HorizontalSpace(width: isCollapsed ? 16 : 10),
              _buildDropdownFilter("Today\n05 July 2026 - 06 July 2026", Icons.calendar_month),
              HorizontalSpace(width: isCollapsed ? 16 : 10),
              _buildIconButton(Icons.archive_outlined),
            ],
          ),
          VerticalSpace(height: isCollapsed ? 24 : 16),

          // ==========================================
          // TABLE HEADERS
          // ==========================================
          Container(
            padding: EdgeInsets.symmetric(vertical: isCollapsed ? 14 : 10, horizontal: 16),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildHeaderCell("ID"),
                _buildHeaderCell("Date"),
                _buildHeaderCell("Time"),
                _buildHeaderCell("Customer"),
                _buildHeaderCell("Platform"),
                _buildHeaderCell("Type"),
                _buildHeaderCell("Table"),
                _buildHeaderCell("Total"),
                _buildHeaderCell("Payment"),
                _buildHeaderCell("Method"),
                _buildHeaderCell("Status"),
                SizedBox(width: isCollapsed ? 60 : 50, child: Text("Action", style: TextStyle(fontWeight: FontWeight.w600, fontSize: isCollapsed ? 13 : 11, color: ColorUtils.textPrimary))),
              ],
            ),
          ),
          VerticalSpace(height: isCollapsed ? 24 : 16),

          // ==========================================
          // EMPTY STATE (CENTER MAIN CONTENT)
          // ==========================================
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Overlapping Stack for Modern Notification Ring Structure
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: isCollapsed ? 140 : 100,
                        height: isCollapsed ? 140 : 100,
                        decoration: const BoxDecoration(
                          color: Color(0xFFEEF2FF),
                          shape: BoxShape.circle,
                        ),
                      ),
                      Icon(
                        Icons.shopping_cart_outlined,
                        size: isCollapsed ? 64 : 48,
                        color: const Color(0xFF8B5CF6),
                      ),
                      Positioned(
                        right: isCollapsed ? 20 : 14,
                        top: isCollapsed ? 28 : 20,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                            color: Color(0xFF4F46E5),
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            "0",
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: isCollapsed ? 12 : 10),
                          ),
                        ),
                      ),
                    ],
                  ),
                  VerticalSpace(height: isCollapsed ? 24 : 16),
                  TextWidget(
                    text: "No Orders Yet",
                    textColor: ColorUtils.textPrimary,
                    fontSize: isCollapsed ? 22 : 18,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                  const VerticalSpace(height: 8),
                  TextWidget(
                    text: "Looks like you don't have any running orders.\nNew orders will appear here.",
                    textColor: ColorUtils.textSecondary,
                    fontSize: isCollapsed ? 14 : 12,
                    fontWeight: FontWeight.w400,
                    letterSpacing: 0.2,
                  ),
                  VerticalSpace(height: isCollapsed ? 24 : 16),
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.add, color: Colors.white, size: isCollapsed ? 18 : 16),
                    label: Text("New Order", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: isCollapsed ? 14 : 13)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4F46E5),
                      padding: EdgeInsets.symmetric(horizontal: isCollapsed ? 24 : 18, vertical: isCollapsed ? 16 : 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      elevation: 0,
                    ),
                  ),
                ],
              ),
            ),
          ),
          VerticalSpace(height: isCollapsed ? 24 : 16),

          // ==========================================
          // FOOTER: Order Segments & Pagination Control
          // ==========================================
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFooterSegmentTab("All Orders", Icons.assignment_outlined, true),
                      const HorizontalSpace(width: 12),
                      _buildFooterSegmentTab("Walk In", Icons.directions_walk, false),
                      const HorizontalSpace(width: 12),
                      _buildFooterSegmentTab("Take Away", Icons.local_mall_outlined, false),
                      const HorizontalSpace(width: 12),
                      _buildFooterSegmentTab("Online", Icons.language, false),
                    ],
                  ),
                ),
              ),
              HorizontalSpace(width: isCollapsed ? 16 : 10),
              Row(
                children: [
                  _buildPageNavButton(Icons.chevron_left, false),
                  const HorizontalSpace(width: 8),
                  Container(
                    width: isCollapsed ? 36 : 32,
                    height: isCollapsed ? 36 : 32,
                    decoration: BoxDecoration(
                      color: const Color(0xFF4F46E5),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Center(
                      child: Text("1", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: isCollapsed ? 14 : 12)),
                    ),
                  ),
                  const HorizontalSpace(width: 8),
                  _buildPageNavButton(Icons.chevron_right, true),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }

  // ==========================================
  // HELPER SUB-WIDGET BUILDERS
  // ==========================================

  Widget _buildStatusTab(String text, String imageIcons, Color accentColor, Color textColor, bool isActive) {
    return InkWell(
      onTap: () {},
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isCollapsed ? 16 : 12,
          vertical: isCollapsed ? 10 : 8,
        ),
        decoration: BoxDecoration(
          color: isActive ? accentColor : ColorUtils.surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: isActive ? Colors.transparent : ColorUtils.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image(
              image: AssetImage(imageIcons),
              height: isCollapsed ? 28 : 22,
              color: textColor,
            ),
            HorizontalSpace(width: isCollapsed ? 10 : 6),
            Text(
              text,
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.w600,
                fontSize: isCollapsed ? 14 : 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdownFilter(String text, IconData icon) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: isCollapsed ? 14 : 10, vertical: 8),
      decoration: BoxDecoration(
        color: ColorUtils.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: ColorUtils.border),
      ),
      child: Row(
        children: [
          Icon(icon, color: ColorUtils.grey600, size: isCollapsed ? 18 : 16),
          HorizontalSpace(width: isCollapsed ? 10 : 6),
          Text(
            text,
            style: TextStyle(fontSize: isCollapsed ? 12 : 10, color: ColorUtils.textPrimary, fontWeight: FontWeight.w500, height: 1.2),
          ),
          HorizontalSpace(width: isCollapsed ? 10 : 6),
          Icon(Icons.keyboard_arrow_down, color: ColorUtils.grey500, size: isCollapsed ? 16 : 14),
        ],
      ),
    );
  }

  Widget _buildIconButton(IconData icon) {
    return Container(
      padding: EdgeInsets.all(isCollapsed ? 12 : 8),
      decoration: BoxDecoration(
        color: ColorUtils.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: ColorUtils.border),
      ),
      child: Icon(icon, color: const Color(0xFF4F46E5), size: isCollapsed ? 20 : 18),
    );
  }

  Widget _buildHeaderCell(String title) {
    return Expanded(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: TextWidget(
              text: title,
              textColor: ColorUtils.textSecondary,
              fontSize: isCollapsed ? 13 : 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 0,
              overflow: TextOverflow.ellipsis,
              maxLine: 1,
            ),
          ),
          const HorizontalSpace(width: 4),
          Icon(Icons.unfold_more, size: isCollapsed ? 14 : 12, color: ColorUtils.grey400),
        ],
      ),
    );
  }

  Widget _buildFooterSegmentTab(String title, IconData icon, bool isSelected) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: isCollapsed ? 24 : 16, vertical: isCollapsed ? 14 : 10),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFEEF2FF) : ColorUtils.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: isSelected ? const Color(0xFF4F46E5) : ColorUtils.border),
      ),
      child: Row(
        children: [
          Icon(icon, color: isSelected ? const Color(0xFF4F46E5) : ColorUtils.grey500, size: isCollapsed ? 20 : 18),
          HorizontalSpace(width: isCollapsed ? 10 : 8),
          Text(
            title,
            style: TextStyle(
              color: isSelected ? const Color(0xFF4F46E5) : ColorUtils.textSecondary,
              fontWeight: FontWeight.w600,
              fontSize: isCollapsed ? 14 : 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageNavButton(IconData icon, bool enabled) {
    return Container(
      width: isCollapsed ? 36 : 32,
      height: isCollapsed ? 36 : 32,
      decoration: BoxDecoration(
        color: ColorUtils.surface,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: ColorUtils.border),
      ),
      child: Icon(icon, color: enabled ? ColorUtils.textPrimary : ColorUtils.grey300, size: isCollapsed ? 20 : 18),
    );
  }
}
