import 'package:flutter/material.dart';

import '../core/app_colors.dart';

/// White page with three soft ice-blue glows. Wrap the WHOLE scrolling page with it,
/// not only the visible screen, because the glows are placed by page height.
class CanvasBackground extends StatelessWidget {
  const CanvasBackground({super.key, required this.child, this.showWave = false});

  final Widget child;
  final bool showWave; // Home page only

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(painter: _CanvasPainter(showWave), child: child),
    );
  }
}

class _CanvasPainter extends CustomPainter {
  const _CanvasPainter(this.showWave);

  final bool showWave;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = AppColors.surface);
    // x, y, radiusX, radiusY as parts of the page size, like the CSS gradients.
    _glow(canvas, size, 0.50, 0.92, 0.80, 0.40, AppColors.iceBlue, 0.75, 0.65);
    _glow(canvas, size, 0.88, 0.72, 0.65, 0.55, AppColors.skyMist, 0.85, 0.60);
    _glow(canvas, size, 0.15, 0.18, 0.75, 0.50, AppColors.iceBlue, 0.95, 0.65);
    if (showWave) _wave(canvas, size);
  }

  void _glow(
    Canvas canvas,
    Size size,
    double x,
    double y,
    double rx,
    double ry,
    Color color,
    double opacity,
    double end,
  ) {
    canvas.save();
    canvas.clipRect(Offset.zero & size);
    canvas.translate(size.width * x, size.height * y);
    canvas.scale(size.width * rx, size.height * ry); // unit circle becomes the ellipse
    canvas.drawCircle(
      Offset.zero,
      1,
      Paint()
        ..shader = RadialGradient(
          colors: [
            color.withValues(alpha: opacity),
            color.withValues(alpha: 0),
          ],
          stops: [0, end],
        ).createShader(Rect.fromCircle(center: Offset.zero, radius: 1)),
    );
    canvas.restore();
  }

  // The SVG ribbon: viewBox 1440 x 360, stretched to full width and 384px height,
  // centred on the page, 60% opacity.
  void _wave(Canvas canvas, Size size) {
    const height = 384.0;
    canvas.save();
    canvas.translate(0, (size.height - height) / 2);
    canvas.clipRect(Rect.fromLTWH(0, 0, size.width, height));
    canvas.scale(size.width / 1440, height / 360);

    final ribbon = Path()
      ..moveTo(-40, 220)
      ..cubicTo(320, 90, 640, 320, 1020, 180)
      ..cubicTo(1240, 100, 1380, 160, 1480, 120)
      ..lineTo(1480, 360)
      ..lineTo(-40, 360)
      ..close();
    canvas.drawPath(
      ribbon,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.iceBlue.withValues(alpha: 0.48),
            AppColors.skyMist.withValues(alpha: 0.27),
            AppColors.iceBlue.withValues(alpha: 0.42),
          ],
        ).createShader(const Rect.fromLTWH(0, 100, 1440, 220)),
    );

    final line = Path()
      ..moveTo(-40, 270)
      ..cubicTo(380, 160, 720, 340, 1100, 210)
      ..cubicTo(1280, 150, 1400, 200, 1480, 170);
    canvas.drawPath(
      line,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..color = AppColors.skyMist.withValues(alpha: 0.42),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_CanvasPainter old) => old.showWave != showWave;
}
