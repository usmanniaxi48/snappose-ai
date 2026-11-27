import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';

/// Vector Google "G" emblem rendered with official four-color brand segments.
class GoogleLogoIcon extends StatelessWidget {
  final double size;

  const GoogleLogoIcon({
    super.key,
    this.size = AppSpacing.authGoogleIconSize,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: const _GoogleLogoPainter(),
    );
  }
}

class _GoogleLogoPainter extends CustomPainter {
  const _GoogleLogoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final strokeWidth = size.width * 0.2;
    final rect = Rect.fromCircle(
      center: Offset(size.width / 2, size.height / 2),
      radius: (size.width - strokeWidth) / 2,
    );

    Paint arcPaint(Color color) => Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;

    // Red top-right/top-left arc
    canvas.drawArc(rect, -2.35, 1.55, false, arcPaint(AppColors.googleRed));
    // Yellow left arc
    canvas.drawArc(rect, 2.35, 1.58, false, arcPaint(AppColors.googleYellow));
    // Green bottom arc
    canvas.drawArc(rect, 0.78, 1.57, false, arcPaint(AppColors.googleGreen));
    // Blue right arc
    canvas.drawArc(rect, -0.05, 0.85, false, arcPaint(AppColors.googleBlue));

    // Horizontal blue crossbar
    final barPaint = Paint()
      ..color = AppColors.googleBlue
      ..style = PaintingStyle.fill;
    final barHeight = strokeWidth * 0.95;
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.50,
        (size.height - barHeight) / 2,
        size.width * 0.45,
        barHeight,
      ),
      barPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
