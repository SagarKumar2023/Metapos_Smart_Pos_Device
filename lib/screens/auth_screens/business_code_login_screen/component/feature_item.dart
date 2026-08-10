import 'package:flutter/material.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/widgets/text_widget.dart';

class FeatureItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const FeatureItem({
    super.key, // Migrated to modern super parameters
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: ColorUtils.primary.withOpacity(0.1), // Fixed missing featureIconBg token
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: ColorUtils.primary, // Fixed missing textGreyMuted token
            size: 18,
          ),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            TextWidget(
              text: title,
              textColor: ColorUtils.textPrimary, // Fixed missing textSlateMedium token
              fontSize: 11,
              fontWeight: FontWeight.w600,
              height: 1.2,
            ),
            TextWidget(
              text: subtitle,
              textColor: ColorUtils.textSecondary, // Fixed missing textSlateMedium token
              fontSize: 11,
              fontWeight: FontWeight.w500, // Slightly lighter weight for modern subtitle visual hierarchy
              height: 1.2,
            ),
          ],
        ),
      ],
    );
  }
}