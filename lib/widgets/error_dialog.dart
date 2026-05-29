import 'dart:async';
import 'package:flutter/material.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/widgets/text_widget.dart';

class ErrorDialog extends StatefulWidget {
  final String alertName;
  final String alertMessage;

  const ErrorDialog({
    super.key,
    required this.alertName,
    required this.alertMessage,
  });

  @override
  State<ErrorDialog> createState() => _ErrorDialogState();
}

class _ErrorDialogState extends State<ErrorDialog> with SingleTickerProviderStateMixin {
  late AnimationController _progressController;
  Timer? _dismissTimer;

  @override
  void initState() {
    super.initState();

    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );

    _progressController.forward();

    _dismissTimer = Timer(const Duration(milliseconds: 2500), () {
      if (mounted) {
        Navigator.of(context).pop();
      }
    });
  }

  @override
  void dispose() {
    _dismissTimer?.cancel();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        elevation: 0,
        backgroundColor: Colors.transparent,
        child: Container(
          constraints: const BoxConstraints(maxWidth: 420),
          decoration: BoxDecoration(
            // 💡 ENHANCEMENT 1: Crisp pure white background surface for clarity
            color: ColorUtils.cardBg,
            borderRadius: BorderRadius.circular(16),
            // Precise minimal border boundary using standard token colors
            border: Border.all(
              color: ColorUtils.borderLight,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: ColorUtils.textNavy.withOpacity(0.08),
                blurRadius: 24,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // 1. LEFT SIDE: Structural Micro-Accent Bar Indicator
                      Container(
                        width: 5,
                        color: ColorUtils.primaryAccent,
                      ),

                      // 2. MIDDLE CONTENT: Asymmetric Information Frame
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(16, 20, 12, 20),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // Soft-tinted ambient icon container background
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: ColorUtils.primaryAccent.withOpacity(0.08),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  Icons.error_outline_rounded,
                                  color: ColorUtils.primaryAccent,
                                  size: 22,
                                ),
                              ),
                              const SizedBox(width: 14),

                              // Main Typography Text Stacks
                              Expanded(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // 💡 ENHANCEMENT 2: Readable, authoritative bold category label
                                    TextWidget(
                                      text: widget.alertName.toUpperCase(),
                                      fontSize: 11,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 1.1,
                                      textColor: ColorUtils.primaryAccent,
                                    ),
                                    const SizedBox(height: 4),
                                    // 💡 ENHANCEMENT 3: Premium high-contrast text color choice
                                    TextWidget(
                                      text: widget.alertMessage,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      textColor: ColorUtils.textNavy,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // 3. RIGHT SIDE: Clean Dismiss Vector Button
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: Center(
                          child: IconButton(
                            onPressed: () => Navigator.of(context).pop(),
                            icon: const Icon(Icons.close_rounded, size: 18),
                            // 💡 ENHANCEMENT 4: Styled cleanly using Slate tokens to avoid harsh black color matching
                            color: ColorUtils.textGreyLight,
                            hoverColor: ColorUtils.primaryAccent.withOpacity(0.05),
                            splashRadius: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // 4. KINETIC RUNNING TIMER STRIP
                AnimatedBuilder(
                  animation: _progressController,
                  builder: (context, child) {
                    return LinearProgressIndicator(
                      value: 1.0 - _progressController.value,
                      minHeight: 2.5,
                      backgroundColor: Colors.transparent,
                      valueColor: const AlwaysStoppedAnimation<Color>(ColorUtils.primaryAccent),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}