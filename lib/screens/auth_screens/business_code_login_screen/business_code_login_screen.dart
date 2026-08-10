import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:metapos_mini/screens/auth_screens/business_code_login_screen/component/feature_item.dart';
import 'package:metapos_mini/screens/auth_screens/manager_login_screen.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/utils/image_utils.dart';
import 'package:metapos_mini/utils/screen_size.dart';
import 'package:metapos_mini/widgets/error_dialog.dart';
import 'package:metapos_mini/widgets/text_widget.dart';
import 'package:metapos_mini/widgets/textfield_widget.dart';

class BusinessCodeLoginScreen extends StatefulWidget {
  const BusinessCodeLoginScreen({super.key});

  @override
  State<BusinessCodeLoginScreen> createState() => _BusinessCodeLoginScreenState();
}

class _BusinessCodeLoginScreenState extends State<BusinessCodeLoginScreen> {
  final TextEditingController _businessCodeController = TextEditingController();

  @override
  void dispose() {
    _businessCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double width = screenWidth(context);
    final bool isMobileOrTablet = width < 900;

    return Scaffold(
      backgroundColor: ColorUtils.background,
      body: SafeArea(
        top: isMobileOrTablet,
        bottom: isMobileOrTablet,
        child: Row(
          children: [
            // Left Sidebar Promo Layout Panel
            if (!isMobileOrTablet)
              // // text color should be display properly
              // Expanded(
              //   flex: 3,
              //   child: Container(
              //     decoration: const BoxDecoration(
              //       gradient: LinearGradient(
              //         begin: Alignment.topLeft,
              //         end: Alignment.bottomRight,
              //         colors: [
              //           ColorUtils.primary,
              //           ColorUtils.primary, // Using primary since primaryAccent is unavailable
              //         ],
              //       ),
              //     ),
              //     padding: EdgeInsets.symmetric(
              //       horizontal: (width * 0.025) > 40.0 ? 40.0 : (width * 0.025),
              //       vertical: 60.0,
              //     ),
              //     child: Column(
              //       crossAxisAlignment: CrossAxisAlignment.start,
              //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //       children: [
              //         // Branding Asset Identity Block
              //         Center(
              //           child: Container(
              //             height: 100,
              //             alignment: Alignment.centerLeft,
              //             child: Image.asset(
              //               ImageUtils.MetaposLogoLight,
              //               fit: BoxFit.contain,
              //               errorBuilder: (context, error, stackTrace) {
              //                 return Container(
              //                   padding: const EdgeInsets.all(12),
              //                   decoration: BoxDecoration(
              //                     color: ColorUtils.surface.withOpacity(0.1),
              //                     borderRadius: BorderRadius.circular(16),
              //                   ),
              //                   child: const Icon(
              //                     Icons.storefront_rounded,
              //                     color: ColorUtils.surface,
              //                     size: 36,
              //                   ),
              //                 );
              //               },
              //             ),
              //           ),
              //         ),
              //
              //         // Promotional Narrative Copy
              //         Column(
              //           crossAxisAlignment: CrossAxisAlignment.start,
              //           children: [
              //             Container(
              //               width: 40,
              //               height: 4,
              //               color: ColorUtils.surface,
              //             ),
              //             const SizedBox(height: 24),
              //             const TextWidget(
              //               text: 'Welcome to',
              //               textColor: ColorUtils.textSecondary,
              //               fontSize: 16,
              //               fontWeight: FontWeight.w400,
              //             ),
              //             const SizedBox(height: 8),
              //             const TextWidget(
              //               text: 'Smart & Fully\nIntegrated',
              //               textColor: ColorUtils.textPrimary,
              //               fontSize: 32,
              //               fontWeight: FontWeight.bold,
              //               height: 1.2,
              //             ),
              //             const SizedBox(height: 16),
              //             const TextWidget(
              //               text: 'Cloud-based order\nmanagement solution.',
              //               textColor: ColorUtils.textSecondary,
              //               fontSize: 16,
              //               height: 1.4,
              //             ),
              //           ],
              //         ),
              //
              //         // Legal Footer Row
              //         const Wrap(
              //           crossAxisAlignment: WrapCrossAlignment.center,
              //           children: [
              //             TextWidget(
              //               text: '© 2024 ',
              //               textColor: ColorUtils.textSecondary,
              //               fontSize: 12,
              //             ),
              //             TextWidget(
              //               text: 'MetaPos',
              //               textColor: ColorUtils.surface,
              //               fontSize: 12,
              //               fontWeight: FontWeight.bold,
              //             ),
              //             TextWidget(
              //               text: '. All rights reserved.',
              //               textColor: ColorUtils.textSecondary,
              //               fontSize: 12,
              //             ),
              //           ],
              //         )
              //       ],
              //     ),
              //   ),
              // ),

              Expanded(
                flex: 3,
                child: Container(
                  decoration: const BoxDecoration(
                    // gradient: LinearGradient(
                    //   begin: Alignment.topLeft,
                    //   end: Alignment.bottomRight,
                    //   colors: [
                    //     ColorUtils.primary,
                    //     ColorUtils.primaryLight, // Added variation for better look
                    //   ],
                    // ),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        ColorUtils.primary,
                        ColorUtils.primary, // Using primary since primaryAccent is unavailable
                      ],
                    ),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: (width * 0.025) > 40.0 ? 40.0 : (width * 0.025),
                    vertical: 60.0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Branding Asset
                      Center(
                        child: Container(
                          height: 100,
                          alignment: Alignment.centerLeft,
                          child: Image.asset(
                            ImageUtils.MetaposLogoLight,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Icon(
                                  Icons.storefront_rounded,
                                  color: Colors.white,
                                  size: 36,
                                ),
                              );
                            },
                          ),
                        ),
                      ),

                      // Promotional Narrative Copy
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Container(
                          //   width: 40,
                          //   height: 4,
                          //   color: ColorUtils.secondary, // Use accent color for the line
                          // ),
                          const SizedBox(height: 24),
                          TextWidget(
                            text: 'Welcome to',
                            // FIX: Use white with opacity on dark backgrounds
                            textColor: Colors.white.withOpacity(0.7),
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                          const SizedBox(height: 8),
                          const TextWidget(
                            text: 'Smart & Fully\nIntegrated',
                            // FIX: Use pure white for headings on dark backgrounds
                            textColor: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                          const SizedBox(height: 16),
                          TextWidget(
                            text: 'Cloud-based order\nmanagement solution.',
                            // FIX: Use white with opacity
                            textColor: Colors.white.withOpacity(0.7),
                            fontSize: 16,
                            height: 1.4,
                          ),
                        ],
                      ),

                      // Legal Footer Row
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          TextWidget(
                            text: '© 2024 ',
                            textColor: Colors.white.withOpacity(0.5),
                            fontSize: 12,
                          ),
                          const TextWidget(
                            text: 'MetaPos',
                            textColor: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                          TextWidget(
                            text: '. All rights reserved.',
                            textColor: Colors.white.withOpacity(0.5),
                            fontSize: 12,
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),

            // Right Form Core Canvas Section
            Expanded(
              flex: isMobileOrTablet ? 10 : 7,
              child: Container(
                alignment: Alignment.center,
                padding: EdgeInsets.all(isMobileOrTablet ? 16.0 : 40.0),
                child: SingleChildScrollView(
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 500),
                    decoration: BoxDecoration(
                      color: ColorUtils.surface,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: ColorUtils.textPrimary.withOpacity(0.04),
                          blurRadius: 24,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: EdgeInsets.all(isMobileOrTablet ? 24.0 : 40.0),
                          child: Column(
                            children: [
                              // Circular Emblem Asset Badge
                              Container(
                                width: 70,
                                height: 70,
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: ColorUtils.border.withOpacity(0.2),
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                child: Image.asset(
                                  ImageUtils.MetaposLogoLightM,
                                  fit: BoxFit.contain,
                                ),
                              ),
                              const SizedBox(height: 24),

                              // Headline Group
                              const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  TextWidget(
                                    text: "Let's ",
                                    textColor: ColorUtils.textPrimary,
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  TextWidget(
                                    text: 'Get Started',
                                    textColor: ColorUtils.primary,
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              const TextWidget(
                                text: 'Enter your business code to continue',
                                textColor: ColorUtils.textSecondary,
                                fontSize: 14,
                              ),
                              const SizedBox(height: 32),

                              // Input Layout Module containing custom TextFieldWidget
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      TextWidget(
                                        text: 'Business Code',
                                        textColor: ColorUtils.textPrimary,
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      TextWidget(
                                        text: ' *',
                                        textColor: ColorUtils.error,
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  TextFieldWidget(
                                    controller: _businessCodeController,
                                    borderRadius: 8.0,
                                    hintText: 'Enter your business code',
                                    hintTextColor: ColorUtils.textSecondary,
                                    labelTextColor: ColorUtils.textPrimary,
                                    enableBorderColor: ColorUtils.border,
                                    focusBorderColor: ColorUtils.primary,
                                    fillColor: ColorUtils.background,
                                    preFixIcon: const Icon(
                                      Icons.language,
                                      color: ColorUtils.textSecondary,
                                      size: 20,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              const Align(
                                alignment: Alignment.centerLeft,
                                child: TextWidget(
                                  text: 'Your business code is provided by your administrator.',
                                  textColor: ColorUtils.textSecondary,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 32),

                              // Submit Action Layer Button
                              Container(
                                width: double.infinity,
                                height: 52,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  gradient: const LinearGradient(
                                    colors: [
                                      ColorUtils.primary,
                                      ColorUtils.primary,
                                    ],
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                  ),
                                ),
                                child: ElevatedButton(
                                  onPressed: () {
                                    final String inputCode = _businessCodeController.text.trim();

                                    if (inputCode.isEmpty) {
                                      showGeneralDialog(
                                        context: context,
                                        barrierDismissible: false,
                                        barrierColor: ColorUtils.textPrimary.withOpacity(0.2),
                                        transitionDuration: const Duration(milliseconds: 200),
                                        pageBuilder: (context, anim1, anim2) => const SizedBox.shrink(),
                                        transitionBuilder: (context, anim1, anim2, child) {
                                          return FadeTransition(
                                            opacity: anim1,
                                            child: ScaleTransition(
                                              scale: Tween<double>(begin: 0.95, end: 1.0).animate(
                                                CurvedAnimation(parent: anim1, curve: Curves.easeOutCubic),
                                              ),
                                              child: const ErrorDialog(
                                                alertName: "Authentication Failed",
                                                alertMessage: "Business code cannot be empty. Please enter your workspace identity token.",
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    } else if (inputCode == "pizzadev") {
                                      FocusScope.of(context).unfocus();

                                      Future.delayed(const Duration(milliseconds: 120), () {
                                        if (!mounted) return;

                                        Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(builder: (context) => const ManagerLoginScreen()),
                                        );
                                      });
                                    } else {
                                      showGeneralDialog(
                                        context: context,
                                        barrierDismissible: false,
                                        barrierColor: ColorUtils.textPrimary.withOpacity(0.2),
                                        transitionDuration: const Duration(milliseconds: 200),
                                        pageBuilder: (context, anim1, anim2) => const SizedBox.shrink(),
                                        transitionBuilder: (context, anim1, anim2, child) {
                                          return FadeTransition(
                                            opacity: anim1,
                                            child: ScaleTransition(
                                              scale: Tween<double>(begin: 0.95, end: 1.0).animate(
                                                CurvedAnimation(parent: anim1, curve: Curves.easeOutCubic),
                                              ),
                                              child: const ErrorDialog(
                                                alertName: "Invalid Business Code",
                                                alertMessage: "The business identity token you entered is incorrect. Please verify and try again.",
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    }

                                    debugPrint("Submitted Business Code Verification Check: $inputCode");
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  child: const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.arrow_forward, color: ColorUtils.surface, size: 20),
                                      SizedBox(width: 10),
                                      TextWidget(
                                        text: 'Proceed',
                                        textColor: ColorUtils.surface,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Lower Horizontal Marketing Status Ribbon
                        Container(
                          decoration: BoxDecoration(
                            color: ColorUtils.border.withOpacity(0.1),
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(16),
                              bottomRight: Radius.circular(16),
                            ),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              FeatureItem(
                                icon: Icons.security_outlined,
                                title: 'Secure',
                                subtitle: 'Data Protection',
                              ),
                              FeatureItem(
                                icon: Icons.cloud_queue,
                                title: 'Cloud',
                                subtitle: 'Powered',
                              ),
                              FeatureItem(
                                icon: Icons.flash_on_outlined,
                                title: 'Fast &',
                                subtitle: 'Reliable',
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}