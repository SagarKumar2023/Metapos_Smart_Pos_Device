import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:metapos_mini/utils/color_utils.dart';

class TextWidget extends StatelessWidget {
  final String? text;
  final Color? textColor;
  final Color? textTwoColor;
  final FontWeight? fontWeight;
  final double? fontSize;
  final double? letterSpacing;
  final TextAlign textAlign;
  final TextOverflow? overflow;
  final bool? softSwap;
  final int? maxLine;
  final TextDecoration? textDecoration;
  final Color? decorationColor;
  final bool softWrap;
  final int maxLines;
  final double? height;

  const TextWidget({
    super.key,
    this.text,
    this.textColor,
    this.fontWeight,
    this.fontSize,
    this.textTwoColor,
    this.textAlign = TextAlign.start,
    this.overflow,
    this.softSwap,
    this.maxLine,
    this.textDecoration,
    this.decorationColor,
    this.softWrap = true,
    this.maxLines = 10,
    this.letterSpacing, this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      "$text",
      maxLines: maxLine,
      softWrap: softWrap,
      overflow: overflow,
      textAlign: textAlign,
      style: GoogleFonts.inter(
        textStyle: TextStyle(
          height: height,
          letterSpacing: letterSpacing,
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: textColor,
          decoration: textDecoration,
          decorationColor: decorationColor ?? Colors.black.withOpacity(0.8),
        ),
      ),
    );
  }
}

class HtmlTextWidget extends StatelessWidget {
  final String title;
  const HtmlTextWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Html(
      data: title,
      shrinkWrap: true,
      style: {
        "body": Style(
            margin: Margins.zero,    // <-- Removes default body margin
            padding: HtmlPaddings.zero, // <-- Removes default body padding
            fontSize: FontSize(14.0),
            color: ColorUtils.grey300,
            fontWeight: FontWeight.w400,
            fontFamily: GoogleFonts.inter().fontFamily
        ),
        "p": Style(
            margin: Margins.zero,    // <-- Removes default paragraph spacing
            padding: HtmlPaddings.zero, // <-- Removes default paragraph padding
            fontSize: FontSize(14.0),
            color: ColorUtils.grey300,
            fontWeight: FontWeight.w600,
            textAlign: TextAlign.start,
            fontFamily: GoogleFonts.inter().fontFamily
        ),
        "strong": Style(
            fontWeight: FontWeight.w700,
            fontFamily: GoogleFonts.inter().fontFamily
        ),
        "em": Style(
            fontStyle: FontStyle.italic,
            fontFamily: GoogleFonts.playfair().fontFamily
        ),
      },
    );
  }
}
