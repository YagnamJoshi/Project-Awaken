import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../awaken_theme.dart';

class PrecisionSurface extends StatelessWidget {
  const PrecisionSurface({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    final t = PrecisionTokens.of(context);
    final c = Theme.of(context).colorScheme;
    return Container(
      padding: EdgeInsets.all(t.inset),
      decoration: BoxDecoration(
        color: c.surfaceContainerLow,
        border: Border.all(color: c.outlineVariant),
        borderRadius: BorderRadius.circular(t.radius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .06),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: BorderRadius.circular(t.radius),
        clipBehavior: Clip.antiAlias,
        child: child,
      ),
    );
  }
}

class PrecisionRing extends StatelessWidget {
  const PrecisionRing({
    super.key,
    required this.value,
    required this.child,
    this.dial = false,
  });
  final double value;
  final Widget child;
  final bool dial;
  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    final t = PrecisionTokens.of(context);
    return TweenAnimationBuilder<double>(
      tween: Tween(end: value.clamp(0.0, 1.0).toDouble()),
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : t.motion,
      curve: Curves.easeOutCubic,
      builder: (context, v, child) => CustomPaint(
        painter: _RingPainter(
          v,
          c.primary,
          c.outlineVariant,
          c.onSurfaceVariant,
          t.ringStroke,
          dial,
        ),
        child: Center(child: child),
      ),
      child: child,
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter(
    this.value,
    this.accent,
    this.track,
    this.ink,
    this.stroke,
    this.dial,
  );
  final double value, stroke;
  final Color accent, track, ink;
  final bool dial;
  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final r = (size.shortestSide - stroke * 2) / 2;
    if (r <= 0) return;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, r, paint..color = track);
    if (value > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: r),
        -math.pi / 2,
        math.pi * 2 * value,
        false,
        paint..color = accent,
      );
    }
    if (dial && r > 30) {
      for (var i = 0; i < 60; i++) {
        final a = i * math.pi / 30;
        final unit = Offset(math.sin(a), -math.cos(a));
        canvas.drawLine(
          center + unit * (r - 12),
          center + unit * (r - (i % 5 == 0 ? 22 : 16)),
          Paint()
            ..color = ink.withValues(alpha: i % 5 == 0 ? .65 : .25)
            ..strokeWidth = 1,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) =>
      value != oldDelegate.value ||
      accent != oldDelegate.accent ||
      track != oldDelegate.track ||
      ink != oldDelegate.ink ||
      stroke != oldDelegate.stroke ||
      dial != oldDelegate.dial;
}
