// --- CURVED AMBIENT ART BACKGROUND CANVAS PAINTER ---
import 'package:flutter/cupertino.dart';
import 'package:metapos_mini/utils/color_utils.dart';

class BackgroundWavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint wavePaint = Paint()
    // Replaced non-existent ColorUtils.primaryAccent with actual primary brand property
      ..color = ColorUtils.primary.withOpacity(0.03)
      ..style = PaintingStyle.fill;

    final Path wavePath = Path();
    wavePath.moveTo(0, size.height * 0.45);
    wavePath.cubicTo(
      size.width * 0.2, size.height * 0.3,
      size.width * 0.35, size.height * 0.75,
      size.width, size.height * 0.6,
    );
    wavePath.lineTo(size.width, size.height);
    wavePath.lineTo(0, size.height);
    wavePath.close();

    canvas.drawPath(wavePath, wavePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}