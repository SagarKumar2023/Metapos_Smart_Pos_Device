import 'package:flutter/material.dart';
import 'package:metapos_mini/screens/dashboard_screens/main_RHS_base_screen.dart';
import 'package:metapos_mini/screens/dashboard_screens/main_screen.dart';

class OrderTransactionScreen extends StatelessWidget {
  const OrderTransactionScreen({super.key});
  @override
  Widget build(BuildContext context){
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.canvasBg,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.borderSubtle, width: 1),
          ),
          child:  Icon(Icons.layers_outlined, size: 36, color: AppColors.accentPrimary.withOpacity(0.15)),
        ),
        const SizedBox(height: 20),
        // Text(
        //   title,
        //   textAlign: TextAlign.center,
        //   style: const TextStyle(color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.w700),
        // ),
        const SizedBox(height: 8),
        const Text(
          'Ready to inject trending widgets and layout configurations.',
          style: TextStyle(color: AppColors.textMuted, fontSize: 13, fontWeight: FontWeight.w400),
        ),
      ],
    );
  }
}
