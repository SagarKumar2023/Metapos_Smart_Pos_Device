import 'package:flutter/material.dart';
import 'package:metapos_mini/screens/dashboard_screens/main_screen.dart';
import 'package:metapos_mini/utils/image_utils.dart';
import 'package:metapos_mini/widgets/background_wave_painter.dart';
import 'package:metapos_mini/widgets/error_dialog.dart';
import 'package:metapos_mini/widgets/exit_dialog.dart';
import 'package:metapos_mini/widgets/text_widget.dart';
import 'package:metapos_mini/utils/color_utils.dart';

// --- MAIN STAFF WORKSPACE INITIALIZATION ---
class StaffLoginScreen extends StatefulWidget {
  const StaffLoginScreen({super.key});

  @override
  State<StaffLoginScreen> createState() => _StaffLoginScreenState();
}

class _StaffLoginScreenState extends State<StaffLoginScreen> {
  String _passcode = "";
  bool _obscurePasscode = true;

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final bool isMobileLayout = size.width < 900;

    return Scaffold(
      backgroundColor: ColorUtils.background,
      body: SafeArea(
        child: Stack(
          children: [
            // Abstract Ambient Graphic Fluid Lines Background Layer
            Positioned.fill(
              child: Opacity(
                opacity: 0.45,
                child: CustomPaint(painter: BackgroundWavePainter()),
              ),
            ),

            Column(
              children: [
                // 1. TOP HEADER APP BAR ROW
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Current Timestamp Display Frame Button
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: ColorUtils.surface,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: ColorUtils.grey900.withOpacity(0.02),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.calendar_month_outlined, size: 16, color: ColorUtils.textPrimary),
                            SizedBox(width: 8),
                            TextWidget(
                              text: "Fri 29/May/2026, 4:48 PM",
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              textColor: ColorUtils.textPrimary,
                            ),
                          ],
                        ),
                      ),

                      // Central Dynamic Greeting Heading Node
                      if (!isMobileLayout)
                        const Column(
                          children: [
                            TextWidget(
                              text: "Good Afternoon",
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                              textColor: ColorUtils.textPrimary,
                            ),
                            SizedBox(height: 4),
                            SizedBox(
                              width: 48,
                              height: 3.5,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: ColorUtils.primary,
                                  borderRadius: BorderRadius.all(Radius.circular(2)),
                                ),
                              ),
                            ),
                          ],
                        ),

                      // Right Store Brand Indicator Stack
                      Row(
                        children: [
                          const TextWidget(
                            text: "MetaPOS Pizzaria",
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            textColor: ColorUtils.textPrimary,
                          ),
                          const SizedBox(width: 12),
                          IconButton(
                            onPressed: () {
                              showGeneralDialog(
                                context: context,
                                barrierDismissible: false,
                                barrierLabel: "ExitDialog",
                                barrierColor: ColorUtils.grey900.withOpacity(0.4),
                                transitionDuration: const Duration(milliseconds: 250),
                                pageBuilder: (context, anim1, anim2) => const SizedBox.shrink(),
                                transitionBuilder: (context, anim1, anim2, child) {
                                  return Transform.scale(
                                    scale: Curves.easeInOutBack.transform(anim1.value) * 0.15 + 0.85,
                                    child: FadeTransition(
                                      opacity: anim1,
                                      child: const LogoutAlert(),
                                    ),
                                  );
                                },
                              );
                            },
                            icon: const Icon(Icons.power_settings_new_rounded, color: ColorUtils.primary, size: 28),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                          )
                        ],
                      )
                    ],
                  ),
                ),

                // 2. MIDDLE SPLIT WORKSPACE INTERACTIVE GRID LAYER
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 48.0),
                    child: Flex(
                      direction: isMobileLayout ? Axis.vertical : Axis.horizontal,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // LEFT ELEMENT: Brand Presentation Typography Matrix
                        Flexible(
                          flex: 5,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                children: [
                                  _buildDotGrid(3, 4),
                                  const Spacer(),
                                ],
                              ),
                              const SizedBox(height: 12),

                              SizedBox(
                                height: 150,
                                child: Image.asset(
                                  ImageUtils.MetaposLogoDark,
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: ColorUtils.primary.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: const Icon(
                                        Icons.storefront_rounded,
                                        color: ColorUtils.primary,
                                        size: 36,
                                      ),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(height: 12),

                              Row(
                                children: [
                                  const Spacer(flex: 3),
                                  _buildDotGrid(3, 4),
                                  const Spacer(flex: 1),
                                ],
                              ),
                            ],
                          ),
                        ),

                        if (!isMobileLayout) const SizedBox(width: 48),

                        // RIGHT ELEMENT: Circular Interface Authentication Pin Card
                        Flexible(
                          flex: 5,
                          child: Container(
                            width: 460,
                            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 36),
                            decoration: BoxDecoration(
                              color: ColorUtils.surface,
                              borderRadius: BorderRadius.circular(28),
                              boxShadow: [
                                BoxShadow(
                                  color: ColorUtils.grey900.withOpacity(0.03),
                                  blurRadius: 40,
                                  offset: const Offset(0, 16),
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: ColorUtils.primary.withOpacity(0.08),
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(Icons.lock_open_rounded, color: ColorUtils.primary, size: 24),
                                    ),
                                    const SizedBox(width: 16),
                                    const Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        TextWidget(text: "Staff Login", fontSize: 20, fontWeight: FontWeight.w800, textColor: ColorUtils.textPrimary),
                                        SizedBox(height: 4),
                                        TextWidget(text: "Enter your passcode to continue", fontSize: 13, fontWeight: FontWeight.w400, textColor: ColorUtils.textSecondary),
                                      ],
                                    )
                                  ],
                                ),
                                const SizedBox(height: 24),

                                // PIN Screen Readout Field
                                Container(
                                  height: 54,
                                  padding: const EdgeInsets.symmetric(horizontal: 16),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: ColorUtils.border, width: 1.5),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.lock_outline_rounded, color: ColorUtils.textSecondary, size: 20),
                                      const SizedBox(width: 14),
                                      Expanded(
                                        child: _passcode.isEmpty
                                            ? TextWidget(
                                          text: "Enter Passcode",
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500,
                                          textColor: ColorUtils.textSecondary.withOpacity(0.6),
                                        )
                                            : Container(
                                          alignment: Alignment.centerLeft,
                                          child: SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            reverse: true,
                                            physics: const BouncingScrollPhysics(),
                                            child: Text(
                                              _obscurePasscode ? "• " * _passcode.length : _passcode,
                                              maxLines: 1,
                                              style: const TextStyle(
                                                fontSize: 24,
                                                fontWeight: FontWeight.bold,
                                                letterSpacing: 4,
                                                color: ColorUtils.textPrimary,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      if (_passcode.isNotEmpty)
                                        IconButton(
                                          onPressed: () => setState(() => _obscurePasscode = !_obscurePasscode),
                                          icon: Icon(
                                            _obscurePasscode ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                                            color: ColorUtils.textSecondary,
                                            size: 18,
                                          ),
                                        )
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 28),

                                _buildCircularHardwareKeypad(),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // 3. ANCHORED FOOTER UTILITY STRIP ROW
                Container(
                  margin: const EdgeInsets.all(24),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  decoration: BoxDecoration(
                    color: ColorUtils.background,
                    borderRadius: BorderRadius.circular(40),
                    boxShadow: [
                      BoxShadow(
                        color: ColorUtils.grey900.withOpacity(0.02),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildFooterMetaLink(Icons.language_rounded, "https://metapos.com.au"),
                      if (!isMobileLayout) _buildFooterMetaLink(Icons.headset_mic_outlined, "Contact For Support", showLabelOnly: true),
                      _buildFooterMetaLink(Icons.phone_android_rounded, "+61 449 933 634"),
                      _buildFooterMetaLink(Icons.mail_outline_rounded, "support@metapos.com.au"),
                    ],
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _handleKeypadPress(String input) {
    setState(() {
      if (input == "clear") {
        if (_passcode.isNotEmpty) {
          _passcode = _passcode.substring(0, _passcode.length - 1);
        }
      } else if (input == "submit") {
        _verifyStaffAccessCredentials();
      } else {
        if (_passcode.length < 6) {
          _passcode += input;
        }
      }
    });
  }

  void _verifyStaffAccessCredentials() {
    if (_passcode.isEmpty) {
      showDialog(
        context: context,
        builder: (_) => const ErrorDialog(
          alertName: "Entry Field Empty",
          alertMessage: "Please input your secret terminal passcode.",
        ),
      );
      return;
    }

    if (_passcode == "1") {
      FocusScope.of(context).unfocus();
      Navigator.push(context, MaterialPageRoute(builder: (context) => const MainScreen()));
    } else {
      showDialog(
        context: context,
        builder: (_) => const ErrorDialog(
          alertName: "Access Denied",
          alertMessage: "Invalid terminal passcode token. Verification failed.",
        ),
      );
    }
  }

  Widget _buildDotGrid(int columns, int rows) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(rows, (r) {
        return Row(
          children: List.generate(columns, (c) {
            return Container(
              width: 3.5,
              height: 3.5,
              margin: const EdgeInsets.all(3),
              decoration: const BoxDecoration(color: ColorUtils.primary, shape: BoxShape.circle),
            );
          }),
        );
      }),
    );
  }

  Widget _buildCircularHardwareKeypad() {
    final List<String> gridElements = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "submit", "0", "clear"];
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 1.4,
        crossAxisSpacing: 18,
        mainAxisSpacing: 18,
      ),
      itemCount: gridElements.length,
      itemBuilder: (context, idx) {
        final String tag = gridElements[idx];

        if (tag == "submit") {
          return Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  ColorUtils.primaryLight,
                  ColorUtils.primary,
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: ColorUtils.primary.withOpacity(0.3),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: () => _handleKeypadPress(tag),
              style: ElevatedButton.styleFrom(
                shape: const CircleBorder(),
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                padding: EdgeInsets.zero,
              ),
              child: const Icon(Icons.check_rounded, color: ColorUtils.surface, size: 26),
            ),
          );
        }

        return Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => _handleKeypadPress(tag),
            customBorder: const CircleBorder(),
            child: Ink(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: ColorUtils.grey100,
                boxShadow: [
                  BoxShadow(
                    color: ColorUtils.grey900.withOpacity(0.03),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Center(
                child: tag == "clear"
                    ? const Icon(Icons.backspace_outlined, color: ColorUtils.textPrimary, size: 20)
                    : TextWidget(text: tag, fontSize: 24, fontWeight: FontWeight.bold, textColor: ColorUtils.textPrimary),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildFooterMetaLink(IconData vector, String value, {bool showLabelOnly = false}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(vector, size: 18, color: ColorUtils.primary),
        const SizedBox(width: 8),
        TextWidget(
          text: value,
          fontSize: 13,
          fontWeight: showLabelOnly ? FontWeight.w700 : FontWeight.w500,
          textColor: ColorUtils.textPrimary,
        ),
      ],
    );
  }
}

class MainRHSBaseScreen extends StatelessWidget {
  final Widget content;
  const MainRHSBaseScreen({required this.content, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
          color: ColorUtils.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: ColorUtils.border, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: ColorUtils.grey900.withOpacity(0.03),
              blurRadius: 16,
              offset: const Offset(0, 4),
            )
          ]
      ),
      child: content,
    );
  }
}