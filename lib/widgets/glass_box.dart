import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/app_colors.dart';

/// The glass looks used in the HTML (.krec-glass, .krec-glass-card, ...).
enum GlassStyle {
  panel([Color(0x7AFFFFFF), Color(0x7AFFFFFF)], Offset(0, 16), 40, -8, 0.14),
  card([Color(0x9CFDFEFE), Color(0x8EFBFCFE)], Offset(0, 18), 44, -10, 0.14),
  portalCard([Color(0x9EFFFFFF), Color(0x59F1F5F9)], Offset(0, 18), 44, -10, 0.14),
  pill([Color(0x59F1F5F9), Color(0x59F1F5F9)], Offset(0, 12), 28, -6, 0.12),
  badge([Color(0x94FFFFFF), Color(0x94FFFFFF)], Offset(0, 6), 16, -4, 0.10);

  const GlassStyle(this.colors, this.offset, this.blur, this.spread, this.shadowOpacity);

  final List<Color> colors;
  final Offset offset;
  final double blur; // CSS blur radius
  final double spread;
  final double shadowOpacity;
}

/// Frosted glass container. Every card, pill, badge and field uses this.
///
/// Set [frost] only on a top level box (navbar, card, footer). A glass box inside
/// another one must keep it false: CSS does not blur there either, and each extra
/// BackdropFilter makes scrolling slower.
class GlassBox extends StatelessWidget {
  const GlassBox({
    super.key,
    required this.child,
    this.style = GlassStyle.panel,
    this.radius = 28,
    this.padding = EdgeInsets.zero,
    this.frost = false,
  });

  final Widget child;
  final GlassStyle style;
  final double radius; // use 999 for a full pill
  final EdgeInsets padding;
  final bool frost;

  static const double border = 1.5;

  // CSS: blur(36px) saturate(150%)
  static final ui.ImageFilter _frostFilter = ui.ImageFilter.compose(
    outer: const ColorFilter.matrix(<double>[
      1.3935, -0.3575, -0.0360, 0, 0, //
      -0.1065, 1.1425, -0.0360, 0, 0, //
      -0.1065, -0.3575, 1.4640, 0, 0, //
      0, 0, 0, 1, 0, //
    ]),
    inner: ui.ImageFilter.blur(sigmaX: 36, sigmaY: 36),
  );

  @override
  Widget build(BuildContext context) {
    Widget content = DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: const Alignment(-0.42, -0.91), // CSS 155deg
          end: const Alignment(0.42, 0.91),
          colors: style.colors,
        ),
      ),
      child: Padding(padding: padding + const EdgeInsets.all(border), child: child),
    );
    if (frost) content = BackdropFilter.grouped(filter: _frostFilter, child: content);

    return CustomPaint(
      foregroundPainter: _GlassPainter(style, radius.r),
      child: ClipRRect(borderRadius: BorderRadius.circular(radius.r), child: content),
    );
  }
}

/// Paints what BoxDecoration cannot: a shadow that stays OUTSIDE the box (a normal
/// BoxShadow shows through translucent glass as grey), the white edge, and the
/// bright line along the top.
class _GlassPainter extends CustomPainter {
  const _GlassPainter(this.style, this.radius);

  final GlassStyle style;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final corner = Radius.circular(math.min(radius, size.shortestSide / 2));
    final box = RRect.fromRectAndRadius(rect, corner);

    // 1. Shadow, clipped so nothing is drawn under the glass.
    canvas.save();
    canvas.clipPath(
      Path()
        ..fillType = PathFillType.evenOdd
        ..addRect(rect.inflate(120))
        ..addRRect(box),
    );
    canvas.drawRRect(
      box.shift(style.offset).inflate(style.spread),
      Paint()
        ..color = AppColors.text.withValues(alpha: style.shadowOpacity)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, style.blur / 2),
    );
    canvas.restore();

    // 2. Bright line along the top edge (CSS inset 0 1.5px 0).
    final inner = box.deflate(GlassBox.border);
    canvas.drawPath(
      Path.combine(
        PathOperation.difference,
        Path()..addRRect(inner),
        Path()..addRRect(inner.shift(const Offset(0, GlassBox.border))),
      ),
      Paint()..color = const Color(0xF2FFFFFF),
    );

    // 3. White edge.
    canvas.drawRRect(
      box.deflate(GlassBox.border / 2),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = GlassBox.border
        ..color = const Color(0xD9FFFFFF),
    );
  }

  @override
  bool shouldRepaint(_GlassPainter old) => old.style != style || old.radius != radius;
}
