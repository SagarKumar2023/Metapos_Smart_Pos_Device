import 'package:flutter/material.dart';
import 'package:metapos_mini/models/manager_model.dart';
import 'package:metapos_mini/screens/dashboard_screens/dashboard.dart';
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
      backgroundColor: ColorUtils.backgroundLight,
      body: Stack(
        children: [
          Row(
            children: [
              if (!isMobile)
                Container(
                  width: screenSize.width * 0.26,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        ColorUtils.sidebarGradientStart,
                        ColorUtils.sidebarGradientEnd,
                      ],
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // FIXED: Turned textLight for high contrast readability against the dark gradient
                                  const TextWidget(
                                    text: "Select User",
                                    fontSize: 24,
                                    fontWeight: FontWeight.w700,
                                    textColor: ColorUtils.textLight,
                                    textAlign: TextAlign.start,
                                  ),
                                  const SizedBox(height: 6),
                                  // FIXED: Added slight clean opacity contrast for secondary descriptive subtitle
                                  TextWidget(
                                    text: "Identify yourself to access terminal",
                                    fontSize: 13,
                                    fontWeight: FontWeight.w400,
                                    textColor: ColorUtils.textLight.withOpacity(0.65),
                                    textAlign: TextAlign.start,
                                  ),
                                ],
                              ),
                            ),
                            Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: () {
                                  showGeneralDialog(
                                    context: context,
                                    barrierDismissible: false,
                                    barrierLabel: "ExitDialog",
                                    barrierColor: Colors.black.withOpacity(0.4),
                                    transitionDuration: const Duration(milliseconds: 250),
                                    pageBuilder: (context, anim1, anim2) => const SizedBox.shrink(),
                                    transitionBuilder: (context, anim1, anim2, child) {
                                      return Transform.scale(
                                        scale: Curves.easeInOutBack.transform(anim1.value) * 0.15 + 0.85,
                                        child: FadeTransition(
                                          opacity: anim1,
                                          child: ExitDialog(),
                                        ),
                                      );
                                    },
                                  );
                                },
                                borderRadius: BorderRadius.circular(12),
                                splashColor: Colors.black.withOpacity(0.04),
                                highlightColor: Colors.transparent,
                                child: Ink(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.12), // ✨ FIXED: Subtly translucent glass button blends perfectly with the background gradient
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: Colors.white.withOpacity(0.15),
                                      width: 1,
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.home_rounded,
                                    color: ColorUtils.textLight, // ✨ FIXED: Icons must be bright light over the gradient background
                                    size: 26,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),

                      Expanded(
                        child: ListView.separated(
                          itemCount: _managers.length,
                          physics: const BouncingScrollPhysics(),
                          separatorBuilder: (_, __) => const SizedBox(height: 14),
                          itemBuilder: (context, index) {
                            final manager = _managers[index];
                            final isSelected = _selectedManager?.id == manager.id;

                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  _selectedManager = manager;
                                });
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 250),
                                curve: Curves.fastOutSlowIn,
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  // ✨ FIXED: Selected card matches light workspace backgrounds, unselected cards use a premium tinted deep dark canvas layer
                                  color: isSelected ? Colors.white : ColorUtils.cardUnselectedBg.withOpacity(0.4),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: isSelected
                                        ? ColorUtils.primaryAccent
                                        : Colors.white.withOpacity(0.08),
                                    width: 1.5,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: isSelected
                                          ? ColorUtils.primaryAccent.withOpacity(0.15)
                                          : Colors.transparent,
                                      blurRadius: 16,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    // Hexagon Frame / Avatar Container Box
                                    AnimatedContainer(
                                      duration: const Duration(milliseconds: 250),
                                      height: 46,
                                      width: 46,
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? ColorUtils.primaryAccent.withOpacity(0.08)
                                            : Colors.white.withOpacity(0.05),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: isSelected
                                              ? ColorUtils.primaryAccent.withOpacity(0.2)
                                              : Colors.white.withOpacity(0.1),
                                          width: 1,
                                        ),
                                      ),
                                      child: Center(
                                        child: TextWidget(
                                          text: manager.name.isNotEmpty ? manager.name[0].toUpperCase() : "M",
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                          textColor: isSelected ? ColorUtils.primaryAccent : Colors.white70,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          // ✨ FIXED: Dynamic color flip context matching
                                          TextWidget(
                                            text: manager.name,
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            textColor: isSelected ? ColorUtils.textDark : ColorUtils.textLight,
                                            textAlign: TextAlign.start,
                                          ),
                                          const SizedBox(height: 4),
                                          // ✨ FIXED: Secondary color strings blend neatly
                                          TextWidget(
                                            text: manager.email,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                            textColor: isSelected ? ColorUtils.greyText : Colors.white54,
                                            textAlign: TextAlign.start,
                                          ),
                                        ],
                                      ),
                                    ),
                                    if (isSelected)
                                      const CircleAvatar(
                                        radius: 10,
                                        backgroundColor: ColorUtils.primaryAccent,
                                        child: Icon(
                                          Icons.check,
                                          color: Colors.white,
                                          size: 12,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              // 2. RIGHT PANEL: Pin Entry Terminal Engine Workspace
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(40.0),
                    child: Container(
                      constraints: const BoxConstraints(maxWidth:500),
                      padding: const EdgeInsets.symmetric(vertical: 30.0, horizontal: 30.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.03),
                            blurRadius: 30,
                            offset: const Offset(0, 10),
                          )
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Center(
                            child: Container(
                              height: 100,
                              //alignment: Alignment.centerLeft,
                              child: Image.asset(
                                ImageUtils.MetaposLogoDark,
                                fit: BoxFit.contain,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: ColorUtils.primaryAccent.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: const Icon(
                                      Icons.storefront_rounded,
                                      color: ColorUtils.primaryAccent,
                                      size: 36,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Container(
                            height: 58,
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: ColorUtils.primaryAccent.withOpacity(0.35), width: 1.5),
                              color: Colors.white,
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.lock_outline_rounded, color: Colors.black, size: 22),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: _pinCode.isEmpty
                                      ? TextWidget(
                                    text: "ENTER PASSCODE",
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    textColor: ColorUtils.greyText.withOpacity(0.6),
                                    letterSpacing: 0.5, // Natural spacing for readability placeholder
                                  )
                                      : Text(
                                    _obscurePin ? "• " * _pinCode.length : _pinCode,
                                    style: const TextStyle(
                                      fontSize: 26,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 4,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                                // Hide or disable eye icon toggle when no input is active to keep UI clean
                                if (_pinCode.isNotEmpty)
                                  IconButton(
                                    onPressed: () => setState(() => _obscurePin = !_obscurePin),
                                    icon: Icon(
                                      _obscurePin ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                                      color: Colors.black.withOpacity(0.6),
                                      size: 20,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 15),
                          const SizedBox(height: 15),

                          // Dynamic Layout Structural Matrix Grid Keypad
                          _buildHardwareKeypadGrid(),
                        ],
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),

        ],
      ),
    );
  }
  Widget _buildHardwareKeypadGrid() {
    final List<String> items = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "submit", "0", "clear"];
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 2.1,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final String keyLabel = items[index];
        final bool isActionKey = keyLabel == "submit" || keyLabel == "clear";

        return Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => _handleKeypadInput(keyLabel),
            borderRadius: BorderRadius.circular(12),
            child: Ink(
              decoration: BoxDecoration(
                color: isActionKey ? ColorUtils.primaryAccent : const Color(0xFFFAFAFA),
                borderRadius: BorderRadius.circular(12),
                border: !isActionKey ? Border.all(color: Colors.black.withOpacity(0.04)) : null,
              ),
              child: Center(
                child: isActionKey
                    ? Icon(keyLabel == "submit" ? Icons.check_rounded : Icons.backspace_outlined, color: Colors.white, size: 24)
                    : TextWidget(text: keyLabel, fontSize: 22, fontWeight: FontWeight.w600, textColor: ColorUtils.textDark),
              ),
            ),
          ),
        );
      },
    );
  }

  void _handleKeypadInput(String value) {
    // 💡 GUARD 1: If user hasn't selected a manager layout item, reject inputs (except allowing clear operations)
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
        if (_pinCode.length < 6) { // Max length security standard
          _pinCode += value;
        }
      }
    });
  }
  void _executePinAuthentication() {
    // GUARD 2: Double check execution parameter bounds explicitly before validating credentials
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

    // Verification Parameters Passed successfully -> Execute validation sequence logic
    if (_pinCode == "123456") {
      FocusScope.of(context).unfocus();

      // Smooth micro-delay for terminal session spin-up
      Future.delayed(const Duration(milliseconds: 120), () {
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Dashboard()),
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
      barrierColor: Colors.black.withOpacity(0.15),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) => const SizedBox.shrink(),
      transitionBuilder: (context, anim1, anim2, child) {
        return Transform.scale(
          scale: Curves.easeOutBack.transform(anim1.value) * 0.1 + 0.9,
          child: FadeTransition(
            opacity: anim1,
            child: ErrorDialog(alertName: title, alertMessage: message),
            //child: _ErrorDialog(alertName: title, alertMessage: message),
          ),
        );
      },
    );
  }
}