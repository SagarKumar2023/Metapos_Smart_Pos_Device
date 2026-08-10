import 'package:flutter/material.dart';
import 'package:metapos_mini/utils/color_utils.dart';
class CounterButton extends StatelessWidget {
  final IconData icon ;
  final VoidCallback onTap;
  const CounterButton({super.key, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return  InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: ColorUtils.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: ColorUtils.border, width: 1.2),
        ),
        child: Icon(icon, size: 20, color: ColorUtils.textPrimary),
      ),
    );
  }
}
