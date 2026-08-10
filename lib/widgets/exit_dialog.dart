import 'package:flutter/material.dart';
import 'package:metapos_mini/screens/auth_screens/business_code_login_screen/business_code_login_screen.dart';
import 'package:metapos_mini/screens/auth_screens/manager_login_screen.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/widgets/text_widget.dart';

class ExitDialog extends StatefulWidget {
  const ExitDialog({super.key});

  @override
  State<ExitDialog> createState() => _ExitDialogState();
}

class _ExitDialogState extends State<ExitDialog> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      backgroundColor: ColorUtils.surface,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
              decoration: const BoxDecoration(
                color: ColorUtils.primary,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(width: 20),
                  const TextWidget(
                    text: "ALERT",
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    textColor: ColorUtils.surface,
                  ),
                  InkWell(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: ColorUtils.surface.withOpacity(0.6)),
                      ),
                      child: const Icon(
                        Icons.close_rounded,
                        size: 20,
                        color: ColorUtils.surface,
                      ),
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                children: [
                  const TextWidget(
                    text: "Are you sure to exit from this business?",
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    textColor: ColorUtils.textPrimary,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  const TextWidget(
                    text: "You will be logged out of this business account.",
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    textColor: ColorUtils.textSecondary,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 28),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => Navigator.of(context).pop(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ColorUtils.grey100,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: const TextWidget(
                            text: "CANCEL",
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            textColor: ColorUtils.textSecondary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => const BusinessCodeLoginScreen()),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ColorUtils.error,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: const TextWidget(
                            text: "CONFIRM",
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            textColor: ColorUtils.surface,
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class LogoutAlert extends StatefulWidget {
  const LogoutAlert({super.key});

  @override
  State<LogoutAlert> createState() => LogoutAlertState();
}

class LogoutAlertState extends State<LogoutAlert> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      backgroundColor: ColorUtils.surface,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
              decoration: const BoxDecoration(
                color: ColorUtils.primary,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(width: 20),
                  const TextWidget(
                    text: "Logout Alert",
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    textColor: ColorUtils.surface,
                  ),
                  InkWell(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: ColorUtils.surface.withOpacity(0.6)),
                      ),
                      child: const Icon(
                        Icons.close_rounded,
                        size: 20,
                        color: ColorUtils.surface,
                      ),
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                children: [
                  const TextWidget(
                    text: "Are you sure to logout?",
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    textColor: ColorUtils.textPrimary,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 28),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => Navigator.of(context).pop(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ColorUtils.grey100,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: const TextWidget(
                            text: "CANCEL",
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            textColor: ColorUtils.textSecondary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => const ManagerLoginScreen()),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ColorUtils.error,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: const TextWidget(
                            text: "CONFIRM",
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            textColor: ColorUtils.surface,
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}