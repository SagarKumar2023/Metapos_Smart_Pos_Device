import 'package:flutter/material.dart';
import 'package:metapos_mini/models/manager_model.dart';
import 'package:metapos_mini/screens/auth_screens/staff_login_screen.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/image_utils.dart';
import 'package:metapos_mini/widgets/error_dialog.dart';
import 'package:metapos_mini/widgets/exit_dialog.dart';
import 'package:metapos_mini/widgets/text_widget.dart';

class ManagerLoginScreen extends StatefulWidget {
  const ManagerLoginScreen({super.key});

  @override
  State<ManagerLoginScreen> createState() => _ManagerLoginScreenState();
}

class _ManagerLoginScreenState extends State<ManagerLoginScreen> {
  String _pinCode = "";
  bool _obscurePin = true;
  ManagerModel? _selectedManager;

  final List<ManagerModel> _managers = [
    ManagerModel(id: '1', name: 'Terminal 3', email: 'terminal3@test.com'),
    ManagerModel(id: '2', name: 'manager2', email: 'manager2@pizzaria.metapos.com.au'),
    ManagerModel(id: '3', name: 'Manager', email: 'manager@pizzaria.metapos.com.au'),
  ];

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final bool isMobile = screenSize.width < 850;

    return Scaffold(
      backgroundColor: ColorUtils.background, // Sync with background system token
      body: SafeArea(
        top: isMobile,
        bottom: false,
        child: isMobile
            ? Column(
          children: [
            _buildMobileHeaderPanel(context),
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24.0),
                  child: _buildPinTerminalWorkspace(),
                ),
              ),
            ),
          ],
        )
            : Row(
          children: [
            // Desktop/Tablet Sidebar Profile Workspace Left Column (28% width scale)
            Container(
              width: screenSize.width * 0.28,
              decoration: BoxDecoration(
                color: ColorUtils.surface, // Clean premium side structure
                border: Border(
                  right: BorderSide(color: ColorUtils.border, width: 1.5),
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildProfilePaneHeader(context),
                  const SizedBox(height: 32),
                  Expanded(
                    child: _buildManagerProfileList(isHorizontal: false),
                  ),
                ],
              ),
            ),

            // Main Pin Entry Workspace Right Panel
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(40.0),
                  child: _buildPinTerminalWorkspace(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Builds Header Title Info Text and Global Exit Button Actions
  Widget _buildProfilePaneHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const TextWidget(
                text: "Select User",
                fontSize: 24,
                fontWeight: FontWeight.w700,
                textColor: ColorUtils.textPrimary,
                textAlign: TextAlign.start,
              ),
              const SizedBox(height: 6),
              TextWidget(
                text: "Identify yourself to access terminal",
                fontSize: 13,
                fontWeight: FontWeight.w400,
                textColor: ColorUtils.textSecondary,
                textAlign: TextAlign.start,
              ),
            ],
          ),
        ),
        _buildHomeExitActionButton(context, isDarkBg: false),
      ],
    );
  }

  /// Builds Mobile Optimized Header Variant featuring a Dynamic Horizontal Scrolling User Ribbon
  Widget _buildMobileHeaderPanel(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: ColorUtils.surface,
        border: Border(
          bottom: BorderSide(color: ColorUtils.border, width: 1.5),
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const TextWidget(
                    text: "Terminal Access",
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    textColor: ColorUtils.textPrimary,
                  ),
                  const SizedBox(height: 2),
                  TextWidget(
                    text: "Select profile below to enter passcode",
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    textColor: ColorUtils.textSecondary,
                  ),
                ],
              ),
              _buildHomeExitActionButton(context, isDarkBg: false),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 72,
            child: _buildManagerProfileList(isHorizontal: true),
          ),
        ],
      ),
    );
  }

  /// Reusable Home/Exit Navigation Button Component
  Widget _buildHomeExitActionButton(BuildContext context, {required bool isDarkBg}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          showGeneralDialog(
            context: context,
            barrierDismissible: false,
            barrierLabel: "ExitDialog",
            barrierColor: ColorUtils.textPrimary.withOpacity(0.4),
            transitionDuration: const Duration(milliseconds: 250),
            pageBuilder: (context, anim1, anim2) => const SizedBox.shrink(),
            transitionBuilder: (context, anim1, anim2, child) {
              return Transform.scale(
                scale: Curves.easeInOutBack.transform(anim1.value) * 0.15 + 0.85,
                child: FadeTransition(
                  opacity: anim1,
                  child: const ExitDialog(),
                ),
              );
            },
          );
        },
        borderRadius: BorderRadius.circular(12),
        splashColor: ColorUtils.textPrimary.withOpacity(0.05),
        highlightColor: Colors.transparent,
        child: Ink(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: isDarkBg ? ColorUtils.surface.withOpacity(0.12) : ColorUtils.background,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isDarkBg ? ColorUtils.surface.withOpacity(0.15) : ColorUtils.border,
              width: 1.5,
            ),
          ),
          child: Icon(
            Icons.home_rounded,
            color: isDarkBg ? ColorUtils.surface : ColorUtils.textPrimary,
            size: 24,
          ),
        ),
      ),
    );
  }

  /// Unified Profile List Generator supporting Adaptive Layout Matrices
  Widget _buildManagerProfileList({required bool isHorizontal}) {
    return ListView.separated(
      itemCount: _managers.length,
      scrollDirection: isHorizontal ? Axis.horizontal : Axis.vertical,
      physics: const BouncingScrollPhysics(),
      separatorBuilder: (_, __) => SizedBox(width: isHorizontal ? 12 : 0, height: isHorizontal ? 0 : 12),
      itemBuilder: (context, index) {
        final manager = _managers[index];
        final isSelected = _selectedManager?.id == manager.id;

        return GestureDetector(
          onTap: () => setState(() => _selectedManager = manager),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeInOut,
            width: isHorizontal ? 220 : double.infinity,
            padding: EdgeInsets.all(isHorizontal ? 12 : 16),
            decoration: BoxDecoration(
              color: isSelected ? ColorUtils.primary.withOpacity(0.06) : ColorUtils.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected ? ColorUtils.primary : ColorUtils.border,
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: isSelected ? ColorUtils.primary.withOpacity(0.08) : Colors.transparent,
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                // Avatar Initials Box Frame
                AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  height: isHorizontal ? 40 : 46,
                  width: isHorizontal ? 40 : 46,
                  decoration: BoxDecoration(
                    color: isSelected ? ColorUtils.primary : ColorUtils.border.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: TextWidget(
                      text: manager.name.isNotEmpty ? manager.name[0].toUpperCase() : "M",
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      textColor: isSelected ? ColorUtils.surface : ColorUtils.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 14),

                // Name & Metadata String Blocks
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextWidget(
                        text: manager.name,
                        fontSize: isHorizontal ? 14 : 16,
                        fontWeight: FontWeight.w600,
                        textColor: ColorUtils.textPrimary,
                        textAlign: TextAlign.start,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      TextWidget(
                        text: manager.email,
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        textColor: ColorUtils.textSecondary,
                        textAlign: TextAlign.start,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                if (isSelected && !isHorizontal)
                  CircleAvatar(
                    radius: 10,
                    backgroundColor: ColorUtils.primary,
                    child: Icon(
                      Icons.check,
                      color: ColorUtils.surface,
                      size: 12,
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Builds Pin Access Panel Base Card Workspace
  Widget _buildPinTerminalWorkspace() {
    return Container(
      constraints: const BoxConstraints(maxWidth: 460),
      padding: const EdgeInsets.symmetric(vertical: 36.0, horizontal: 32.0),
      decoration: BoxDecoration(
        color: ColorUtils.surface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: ColorUtils.border, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: ColorUtils.textPrimary.withOpacity(0.02),
            blurRadius: 30,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Upper POS System Identity Section
          Center(
            child: SizedBox(
              height: 75,
              child: Image.asset(
                ImageUtils.MetaposLogoDark,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: ColorUtils.primary.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      Icons.storefront_rounded,
                      color: ColorUtils.primary,
                      size: 32,
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 28),

          // Custom Form Field Passcode Monitor Viewports
          Container(
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: ColorUtils.border, width: 1.5),
              color: ColorUtils.background.withOpacity(0.5),
            ),
            child: Row(
              children: [
                Icon(Icons.lock_outline_rounded, color: ColorUtils.textSecondary, size: 22),
                const SizedBox(width: 14),
                Expanded(
                  child: _pinCode.isEmpty
                      ? TextWidget(
                    text: "ENTER PASSCODE",
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    textColor: ColorUtils.textSecondary.withOpacity(0.6),
                    letterSpacing: 0.5,
                  )
                      : Text(
                    _obscurePin ? "• " * _pinCode.length : _pinCode,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      letterSpacing: _obscurePin ? 6 : 3,
                      color: ColorUtils.textPrimary,
                    ),
                  ),
                ),
                if (_pinCode.isNotEmpty)
                  IconButton(
                    onPressed: () => setState(() => _obscurePin = !_obscurePin),
                    icon: Icon(
                      _obscurePin ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                      color: ColorUtils.textSecondary,
                      size: 20,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 28),

          // Core Numeric Hardware Grid Engine
          _buildHardwareKeypadGrid(),
        ],
      ),
    );
  }

  /// Builds Dynamic Physical Layout Grid Architecture
  Widget _buildHardwareKeypadGrid() {
    final List<String> items = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "submit", "0", "clear"];
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 2.0,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final String keyLabel = items[index];
        final bool isSubmit = keyLabel == "submit";
        final bool isClear = keyLabel == "clear";
        final bool isActionKey = isSubmit || isClear;

        return Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => _handleKeypadInput(keyLabel),
            borderRadius: BorderRadius.circular(14),
            child: Ink(
              decoration: BoxDecoration(
                color: isSubmit
                    ? ColorUtils.primary
                    : isClear
                    ? ColorUtils.textSecondary.withOpacity(0.1)
                    : ColorUtils.background,
                borderRadius: BorderRadius.circular(14),
                border: !isActionKey ? Border.all(color: ColorUtils.border) : null,
              ),
              child: Center(
                child: isActionKey
                    ? Icon(
                  isSubmit ? Icons.check_rounded : Icons.backspace_outlined,
                  color: isSubmit ? ColorUtils.surface : ColorUtils.textPrimary,
                  size: 22,
                )
                    : TextWidget(
                  text: keyLabel,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  textColor: ColorUtils.textPrimary,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _handleKeypadInput(String value) {
    if (_selectedManager == null && value != "clear") {
      _showCustomErrorDialog(
        "Selection Required",
        "Please select an authorized user profile from the terminal list first.",
      );
      return;
    }

    setState(() {
      if (value == "clear") {
        if (_pinCode.isNotEmpty) {
          _pinCode = _pinCode.substring(0, _pinCode.length - 1);
        }
      } else if (value == "submit") {
        _executePinAuthentication();
      } else {
        if (_pinCode.length < 6) {
          _pinCode += value;
        }
      }
    });
  }

  void _executePinAuthentication() {
    if (_selectedManager == null) {
      _showCustomErrorDialog(
        "Selection Required",
        "Please select an authorized user profile from the terminal list first.",
      );
      return;
    }

    if (_pinCode.isEmpty) {
      _showCustomErrorDialog(
        "Authentication Error",
        "Please enter your security access PIN code.",
      );
      return;
    }

    if (_pinCode == "123456") {
      FocusScope.of(context).unfocus();

      Future.delayed(const Duration(milliseconds: 120), () {
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const StaffLoginScreen()),
        );
      });
    } else {
      _showCustomErrorDialog(
        "Access Denied",
        "The entered access code PIN is invalid. Please try again.",
      );
    }
  }

  void _showCustomErrorDialog(String title, String message) {
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: ColorUtils.textPrimary.withOpacity(0.15),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) => const SizedBox.shrink(),
      transitionBuilder: (context, anim1, anim2, child) {
        return Transform.scale(
          scale: Curves.easeOutBack.transform(anim1.value) * 0.1 + 0.9,
          child: FadeTransition(
            opacity: anim1,
            child: ErrorDialog(alertName: title, alertMessage: message),
          ),
        );
      },
    );
  }
}