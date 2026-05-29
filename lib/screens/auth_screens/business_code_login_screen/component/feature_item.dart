import 'package:flutter/material.dart';
import 'package:metapos_mini/utils/color_utils.dart';
import 'package:metapos_mini/widgets/text_widget.dart';
class FeatureItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const FeatureItem({
    Key? key,
    required this.icon,
    required this.title,
    required this.subtitle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration:  BoxDecoration(
            color: ColorUtils.featureIconBg,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: ColorUtils.textGreyMuted, size: 18),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            TextWidget(
              text: title,
              textColor: ColorUtils.textSlateMedium,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              height: 1.2,
            ),
            TextWidget(
              text: subtitle,
              textColor: ColorUtils.textSlateMedium,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              height: 1.2,
            ),
          ],
        ),
      ],
    );
  }
}