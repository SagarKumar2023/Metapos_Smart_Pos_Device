import 'package:flutter/material.dart';
import 'package:metapos_mini/screens/dashboard_screens/Dashboard/dashboard.dart';
import 'package:metapos_mini/screens/dashboard_screens/KDS_display_screen/KDS_display_screen.dart';
import 'package:metapos_mini/screens/dashboard_screens/kitchen_hub_screen/kitchen_hub_screen.dart';
import 'package:metapos_mini/screens/dashboard_screens/menu_dishes_screen/menu_dishes_screen.dart';
import 'package:metapos_mini/screens/dashboard_screens/notification_screen/notification_screen.dart';
import 'package:metapos_mini/screens/dashboard_screens/order_list_screen/order_list_screen.dart';
import 'package:metapos_mini/screens/dashboard_screens/order_transaction_screen/order_transaction_screen.dart';
import 'package:metapos_mini/screens/dashboard_screens/settings_screen/settings_screen.dart';
import 'package:metapos_mini/screens/dashboard_screens/tables_map_screen/tables_map_screen.dart';
import 'package:metapos_mini/screens/dashboard_screens/what_are_you_up_to/what_are_you_up_to.dart';
import 'package:metapos_mini/utils/image_utils.dart';
import 'package:metapos_mini/utils/space_utils.dart';
import 'package:metapos_mini/widgets/text_widget.dart';

class AppColors {
  static const Color accentIndigo = Color(0xFF6366F1);
  static const Color canvasBg = Color(0xFFF1F5F9);
  static const Color surfaceCard = Color(0xFFFFFFFF);
  static const Color accentPrimary = Color(0xFF0F9F68);
  static const Color borderSubtle = Color(0xFFE2E8F0);
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textMuted = Color(0xFF64748B);
  static const Color sidebarHover = Color(0xFFF8FAFC);
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

/// pass _isCollapsed value in the DashboardScreen
class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  bool _isCollapsed = false;
  Key _orderListKey = UniqueKey();

  final List<Map<String, dynamic>> _navigationItems = [
    {'label': 'Dashboard', 'icon': Icons.grid_view_rounded, 'category': 'MAIN'},
    {'label': 'Orders List', 'icon': Icons.receipt_long_rounded, 'category': 'MAIN'},
    {'label': 'Menu/Dishes', 'icon': Icons.restaurant_menu_rounded, 'category': 'MANAGEMENT'},
    {'label': 'Tables Map', 'icon': Icons.table_bar_rounded, 'category': 'MANAGEMENT'},
    {'label': 'KDS Display', 'icon': Icons.fullscreen_rounded, 'category': 'MANAGEMENT'},
    {'label': 'Kitchen Hub', 'icon': Icons.countertops_rounded, 'category': 'MANAGEMENT'},
    {'label': 'Settings', 'icon': Icons.tune_rounded, 'category': 'SYSTEM'},
    {'label': 'Order Transaction', 'icon': Icons.account_balance_wallet_rounded, 'category': 'SYSTEM'},
    {'label': 'What are you up to?', 'icon': Icons.maps_ugc_rounded, 'category': 'SYSTEM'},
    {'label': 'Notification', 'icon': Icons.notifications_active_rounded, 'category': 'SYSTEM'},
  ];

  List<Widget> get _screens => [
        DashboardScreen(isCollapsed: _isCollapsed),
        OrderListScreen(isCollapsed: _isCollapsed, key: _orderListKey),
        const MenuDishesScreen(),
        const TablesMapScreen(),
        const KDSDisplayScreen(),
        const KitchenHubScreen(),
        const SettingsScreen(),
        const OrderTransactionScreen(),
        const WhatAreYouUpTo(),
        const NotificationScreen()
      ];

  @override
  Widget build(BuildContext context) {
    double sidebarWidth = _isCollapsed ? 85 : 280;

    return Scaffold(
      backgroundColor: AppColors.canvasBg,
      body: Row(
        children: [
          // =========================================================
          // PREMIUM MODERN SIDEBAR
          // =========================================================
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.fastOutSlowIn,
            width: sidebarWidth,
            height: double.infinity,
            margin: EdgeInsets.all(14),
            decoration:  BoxDecoration(
              color: AppColors.surfaceCard,
              borderRadius: BorderRadius.circular(14),
             // border: Border(right: BorderSide(color: AppColors.borderSubtle, width: 1.5)),
            ),
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // TOP BRAND HEADER AREA
                Row(
                  mainAxisAlignment: _isCollapsed ? MainAxisAlignment.start : MainAxisAlignment.spaceBetween,
                  children: [
                    if (!_isCollapsed)
                      Expanded(
                        flex: 2,
                        child: SizedBox(
                          child: Image(
                            image: AssetImage(ImageUtils.MetaposLogoDark),
                            alignment: Alignment.centerLeft,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    Flexible(
                      child: InkWell(
                        onTap: () => setState(() => _isCollapsed = !_isCollapsed),
                        borderRadius: BorderRadius.circular(12),
                        hoverColor: AppColors.sidebarHover,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 200),
                            transitionBuilder: (child, animation) => FadeTransition(opacity: animation, child: child),
                              child: _isCollapsed
                                  ? SizedBox(
                                key: const ValueKey('logo_collapsed_btn'),
                                width: 32,
                                height: 32,
                                child: FittedBox(
                                  fit: BoxFit.contain,
                                  child: Image.asset(
                                    ImageUtils.MetaposLogoLightM,
                                    width: 32,
                                    height: 32,
                                  ),
                                ),
                              )
                                : const Icon(
                              Icons.keyboard_double_arrow_left_rounded,
                              key: const ValueKey('arrow_expanded_btn'),
                              color: AppColors.textMuted,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const VerticalSpace(height: 24),

                // Main Navigation List
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: _navigationItems.length,
                    itemBuilder: (context, index) {
                      final item = _navigationItems[index];
                      final bool isSelected = _selectedIndex == index;
                      bool showCategory = index == 0 || _navigationItems[index - 1]['category'] != item['category'];

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (showCategory && !_isCollapsed)
                            Padding(
                              padding: const EdgeInsets.only(left: 12, top: 20, bottom: 8),
                              child: TextWidget(
                                text: item['category'],
                                textColor: AppColors.textMuted,
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 2.0,
                              ),
                            ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 3),
                            child: InkWell(
                              onTap: () {
                                if (_selectedIndex == index && index == 1) {
                                  setState(() {
                                    _orderListKey = UniqueKey();
                                  });
                                }
                                setState(() => _selectedIndex = index);
                              },
                              borderRadius: BorderRadius.circular(12),
                              hoverColor: AppColors.sidebarHover,
                              child: AnimatedContainer(
                                width: _isCollapsed ? 45 : 230,
                                duration: const Duration(milliseconds: 150),
                                padding: _isCollapsed ? const EdgeInsets.all(12) : const EdgeInsets.only(top: 12, left: 16, bottom: 12, right: 16),
                                decoration: BoxDecoration(
                                  color: isSelected ? AppColors.accentPrimary.withOpacity(0.09) : Colors.transparent,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: isSelected ? AppColors.accentPrimary.withOpacity(0.2) : Colors.transparent,
                                    width: 1,
                                  ),
                                ),
                                child: ClipRect(
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    physics: const NeverScrollableScrollPhysics(),
                                    child: Row(
                                      mainAxisAlignment: _isCollapsed ? MainAxisAlignment.center : MainAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: FittedBox(
                                            fit: BoxFit.contain,
                                            child: Icon(
                                              item['icon'],
                                              color: isSelected ? AppColors.accentPrimary : AppColors.textMuted,
                                            ),
                                          ),
                                        ),
                                        if (!_isCollapsed) ...[
                                          const HorizontalSpace(width: 14),
                                          TextWidget(
                                            text: item['label'],
                                            overflow: TextOverflow.ellipsis,
                                            maxLine: 1,
                                            softWrap: false,
                                            textColor: isSelected ? AppColors.accentPrimary : AppColors.textPrimary,
                                            fontSize: 14,
                                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),

                const Divider(color: AppColors.borderSubtle, height: 32, thickness: 1.5),

                // Notifications action item
                _buildBottomActionTile(
                  icon: Icons.notifications_none_rounded,
                  label: 'Notifications',
                  isCollapsed: _isCollapsed,
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.accentPrimary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const TextWidget(
                      text: '3',
                      textColor: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const VerticalSpace(height: 12),

                // Premium User Account Profile Row
                Container(
                  padding: _isCollapsed ? const EdgeInsets.all(8) : const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.canvasBg.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.borderSubtle, width: 1),
                  ),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    physics: const NeverScrollableScrollPhysics(),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.accentPrimary.withOpacity(0.3), width: 1.5),
                          ),
                          child: const CircleAvatar(
                            radius: 16,
                            backgroundColor: Colors.white,
                            child: TextWidget(
                              text: 'RK',
                              textColor: AppColors.textPrimary,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        if (!_isCollapsed) ...[
                          const HorizontalSpace(width: 12),
                          SizedBox(
                            width: 170,
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const TextWidget(
                                        text: 'Rakesh Kumar',
                                        overflow: TextOverflow.ellipsis,
                                        maxLine: 1,
                                        softWrap: false,
                                        textColor: AppColors.textPrimary,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      const VerticalSpace(height: 2),
                                      TextWidget(
                                        text: 'Terminal Admin',
                                        overflow: TextOverflow.ellipsis,
                                        maxLine: 1,
                                        softWrap: false,
                                        textColor: AppColors.textMuted,
                                        fontSize: 11,
                                      ),
                                    ],
                                  ),
                                ),
                                const HorizontalSpace(width: 4),
                                Icon(Icons.logout_rounded, color: AppColors.textMuted.withOpacity(0.7), size: 18),
                              ],
                            ),
                          ),
                        ]
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),

          // =========================================================
          // RIGHT SIDEBAR DISPLAY VIEWPORT
          // =========================================================
          // Expanded(
          //   child: Container(
          //     padding: const EdgeInsets.all(24),
          //     child: MainRHSBaseScreen(
          //       content: IndexedStack(
          //         index: _selectedIndex,
          //         children: _screens,
          //       ),
          //     ),
          //   ),
          // )
          Expanded(
            child: Container(
              padding: const EdgeInsets.only(top: 8,right: 12),
              child:IndexedStack(
                index: _selectedIndex,
                children: _screens,
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildBottomActionTile({required IconData icon, required String label, required bool isCollapsed, Widget? trailing}) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(12),
      hoverColor: AppColors.sidebarHover,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        child: ClipRect(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const NeverScrollableScrollPhysics(),
            child: Row(
              mainAxisAlignment: isCollapsed ? MainAxisAlignment.center : MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 22,
                  height: 22,
                  child: FittedBox(
                    fit: BoxFit.contain,
                    child: Icon(icon, color: AppColors.textMuted),
                  ),
                ),
                if (!isCollapsed) ...[
                  const HorizontalSpace(width: 14),
                  TextWidget(
                    text: label,
                    overflow: TextOverflow.ellipsis,
                    maxLine: 1,
                    softWrap: false,
                    textColor: AppColors.textMuted,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                  if (trailing != null) ...[
                    const HorizontalSpace(width: 4),
                    trailing,
                  ],
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
