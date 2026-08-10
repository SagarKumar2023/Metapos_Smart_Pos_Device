// import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;
// import 'package:flutter/services.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:metapos_mini/utils/color_utils.dart';
//
// class TextFieldWidget extends StatelessWidget {
//   final TextEditingController controller;
//   final FloatingLabelBehavior? floatingLabelBehavior;
//   final String? labelText;
//   final String? hintText;
//   final Widget? preFixIcon;
//   final Widget? suffixIcon;
//   final double borderRadius;
//   final int? maxLength;
//   final Color? enableBorderColor;
//   final Color? hintTextColor;
//   final Color? labelTextColor;
//   final Color? focusBorderColor;
//   final Color? cursorColor;
//   final Color? disableBorderColor;
//
//   final Color? fillColor;
//   final Function(String)? onChanged;
//   final String? Function(String?)? validation;
//   final TextInputType? keyboardType;
//   final bool? readOnly;
//   final bool obscureText;
//   final int? maxLines;
//   final bool enabled;
//   final void Function()? onTap;
//   final void Function(String)? onFieldSubmitted;
//   final List<TextInputFormatter>? inputFormatter;
//
//   const TextFieldWidget({
//     super.key,
//     required this.controller,
//     this.labelText,
//     this.hintText,
//     this.keyboardType,
//     this.readOnly,
//     this.maxLines,
//     this.onTap,
//     this.onFieldSubmitted,
//     this.inputFormatter,
//     required this.borderRadius,
//     this.preFixIcon,
//     this.suffixIcon,
//     this.obscureText = false,
//     this.validation,
//     this.onChanged,
//     this.maxLength,
//     this.fillColor,
//     this.floatingLabelBehavior,
//     this.enableBorderColor,
//     this.hintTextColor,
//     this.labelTextColor,
//     this.enabled = true,
//     this.focusBorderColor,
//     this.disableBorderColor,
//     this.cursorColor,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return TextFormField(
//       enabled: enabled,
//       maxLength: maxLength,
//       onChanged: onChanged,
//       cursorWidth: 1.5,
//       validator: validation,
//       obscureText: obscureText,
//       controller: controller,
//       onTap: onTap,
//       style: GoogleFonts.montserrat(
//         textStyle: TextStyle(
//           fontSize: 14,
//           color: labelTextColor ?? ColorUtils.textPrimary,
//           fontWeight: FontWeight.w500,
//         ),
//       ),
//       keyboardType: keyboardType ?? TextInputType.text,
//       cursorColor: cursorColor ?? ColorUtils.primary,
//       decoration: InputDecoration(
//         contentPadding: const EdgeInsets.symmetric(
//           horizontal: 12,
//         ),
//         labelText: labelText,
//         enabled: enabled,
//         labelStyle: GoogleFonts.montserrat(
//           textStyle: TextStyle(
//             fontSize: 15,
//             color: labelTextColor ?? ColorUtils.textSecondary,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//         floatingLabelBehavior: floatingLabelBehavior,
//         counterText: '',
//         hintText: hintText,
//         prefixIcon: preFixIcon,
//         suffixIcon: suffixIcon,
//         fillColor: fillColor ?? Colors.transparent,
//         filled: true,
//         hintStyle: GoogleFonts.montserrat(
//           textStyle: TextStyle(
//             fontSize: 14,
//             color: hintTextColor ?? ColorUtils.grey400,
//             fontWeight: FontWeight.w400,
//           ),
//         ),
//         disabledBorder: OutlineInputBorder(
//           borderSide: BorderSide(
//             color: disableBorderColor ?? ColorUtils.grey300,
//             width: 1.2,
//           ),
//           borderRadius: BorderRadius.circular(borderRadius),
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderSide: BorderSide(
//             color: enableBorderColor ?? ColorUtils.border,
//             width: 1.2,
//           ),
//           borderRadius: BorderRadius.circular(borderRadius),
//         ),
//         focusedErrorBorder: OutlineInputBorder(
//           borderSide: const BorderSide(
//             color: ColorUtils.error,
//             width: 1.2,
//           ),
//           borderRadius: BorderRadius.circular(borderRadius),
//         ),
//         errorBorder: OutlineInputBorder(
//           borderSide: const BorderSide(
//             color: ColorUtils.error,
//             width: 1.2,
//           ),
//           borderRadius: BorderRadius.circular(borderRadius),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(borderRadius),
//           borderSide: BorderSide(
//             color: focusBorderColor ?? ColorUtils.primary,
//             width: 1.2,
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:metapos_mini/utils/color_utils.dart';

class TextFieldWidget extends StatelessWidget {
  final TextEditingController controller;
  final FloatingLabelBehavior? floatingLabelBehavior;
  final String? labelText;
  final String? hintText;
  final Widget? preFixIcon;
  final Widget? suffixIcon;
  final double borderRadius;
  final int? maxLength;
  final Color? enableBorderColor;
  final Color? hintTextColor;
  final Color? labelTextColor;
  final Color? focusBorderColor;
  final Color? cursorColor;
  final Color? disableBorderColor;

  final Color? fillColor;
  final Function(String)? onChanged;
  final String? Function(String?)? validation;
  final TextInputType? keyboardType;
  final bool? readOnly;
  final bool obscureText;
  final int? maxLines;
  final bool enabled;
  final void Function()? onTap;
  final void Function(String)? onFieldSubmitted;
  final List<TextInputFormatter>? inputFormatter;

  const TextFieldWidget({
    super.key,
    required this.controller,
    this.labelText,
    this.hintText,
    this.keyboardType,
    this.readOnly,
    this.maxLines = 1, // Default ko 1 rakha hai single-line inputs ke liye
    this.onTap,
    this.onFieldSubmitted,
    this.inputFormatter,
    required this.borderRadius,
    this.preFixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.validation,
    this.onChanged,
    this.maxLength,
    this.fillColor,
    this.floatingLabelBehavior,
    this.enableBorderColor,
    this.hintTextColor,
    this.labelTextColor,
    this.enabled = true,
    this.focusBorderColor,
    this.disableBorderColor,
    this.cursorColor,
  });

  @override
  Widget build(BuildContext context) {
    // maxLines agar null ho toh safe fallback 1 rakhein
    final effectiveMaxLines = maxLines ?? 1;

    return TextFormField(
      enabled: enabled,
      maxLength: maxLength,
      onChanged: onChanged,
      cursorWidth: 1.5,
      validator: validation,
      obscureText: obscureText,
      controller: controller,
      onTap: onTap,
      maxLines: maxLines, // TextFormField handles null automatically for dynamic auto-grow
      style: GoogleFonts.montserrat(
        textStyle: TextStyle(
          fontSize: 14,
          color: labelTextColor ?? ColorUtils.textPrimary,
          fontWeight: FontWeight.w500,
        ),
      ),
      // ! operator ki jagah effectiveMaxLines use kiya
      keyboardType: effectiveMaxLines > 1 ? TextInputType.multiline : (keyboardType ?? TextInputType.text),
      cursorColor: cursorColor ?? ColorUtils.primary,
      decoration: InputDecoration(
        alignLabelWithHint: true,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 12,
          // ! operator ki jagah effectiveMaxLines use kiya safely
          vertical: effectiveMaxLines > 1 ? 12 : 0,
        ),
        labelText: labelText,
        enabled: enabled,
        labelStyle: GoogleFonts.montserrat(
          textStyle: TextStyle(
            fontSize: 15,
            color: labelTextColor ?? ColorUtils.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        floatingLabelBehavior: floatingLabelBehavior,
        counterText: '',
        hintText: hintText,
        prefixIcon: preFixIcon,
        suffixIcon: suffixIcon,
        fillColor: fillColor ?? Colors.transparent,
        filled: true,
        hintStyle: GoogleFonts.montserrat(
          textStyle: TextStyle(
            fontSize: 14,
            color: hintTextColor ?? ColorUtils.grey400,
            fontWeight: FontWeight.w400,
          ),
        ),
        disabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: disableBorderColor ?? ColorUtils.grey300,
            width: 1.2,
          ),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: enableBorderColor ?? ColorUtils.border,
            width: 1.2,
          ),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: ColorUtils.error,
            width: 1.2,
          ),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: ColorUtils.error,
            width: 1.2,
          ),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(
            color: focusBorderColor ?? ColorUtils.primary,
            width: 1.2,
          ),
        ),
      ),
    );
  }
}