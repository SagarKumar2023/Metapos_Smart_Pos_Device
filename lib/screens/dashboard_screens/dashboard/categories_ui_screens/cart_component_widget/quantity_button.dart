import 'package:flutter/material.dart';
import 'package:metapos_mini/utils/color_utils.dart';
class QuantityButton extends StatelessWidget {
  final IconData icon ;
  final VoidCallback onTap ;
  const QuantityButton({super.key, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: onTap,
        child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Icon(
                icon, size: 14,
                color: ColorUtils.grey700
            )
        )
    );
  }
}
