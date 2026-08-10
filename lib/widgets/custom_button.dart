import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:metapos_mini/widgets/text_widget.dart';
class CustomButton extends StatelessWidget {
  final String btnName;
  final VoidCallback onTap;
  const CustomButton({super.key, required this.btnName, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 48,
        decoration: BoxDecoration(
          color: const Color(0xFF10B981),
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child:  TextWidget(
          text: btnName,
          fontWeight: FontWeight.bold,
          fontSize: 15,
          textColor: Colors.white,
        ),
      ),
    );
  }
}
