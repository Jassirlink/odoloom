import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../domain/garage_repository.dart';
import '../theme/midnight_garage.dart';

class GarageMark extends StatelessWidget {
  const GarageMark({super.key, this.size = 42, this.progress = 1});

  final double size;
  final double progress;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(painter: _MarkPainter(colors.primary, progress)),
    );
  }
}

class _MarkPainter extends CustomPainter {
  const _MarkPainter(this.color, this.progress);

  final Color color;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 48, size.height / 48);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.1
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      const Rect.fromLTRB(6, 6, 42, 42),
      math.pi * .8,
      math.pi * 1.4 * progress,
      false,
      paint,
    );
    final angle = math.pi * (.8 + progress * .94);
    const center = Offset(24, 24);
    canvas.drawLine(
      center,
      center + Offset(math.cos(angle), math.sin(angle)) * 11,
      paint,
    );
    canvas.drawCircle(center, 2, paint..style = PaintingStyle.fill);
    for (var tick = 0; tick < 3; tick++) {
      final left = 16.5 + tick * 5.5;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(left, 34, 4, 4.5),
          const Radius.circular(1),
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_MarkPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.progress != progress;
}

class VehicleArt extends StatelessWidget {
  const VehicleArt({super.key, this.type = VehicleType.car});

  final VehicleType type;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return RepaintBoundary(
      child: CustomPaint(
        painter: _VehiclePainter(type, colors.primary, colors.onSurface),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _VehiclePainter extends CustomPainter {
  const _VehiclePainter(this.type, this.accent, this.ink);

  final VehicleType type;
  final Color accent;
  final Color ink;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = math.min(size.width / 360, size.height / 190);
    canvas.translate(
      (size.width - 360 * scale) / 2,
      (size.height - 190 * scale) / 2,
    );
    canvas.scale(scale);
    final line = Paint()
      ..color = accent
      ..strokeWidth = 1.8
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    final faint = Paint()
      ..color = accent.withValues(alpha: .22)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (var i = 0; i < 4; i++) {
      final y = 141.0 + i * 11;
      canvas.drawLine(
        Offset(12 + i * 10.0, y),
        Offset(348 - i * 10.0, y),
        faint,
      );
    }
    for (var i = -3; i <= 3; i++) {
      canvas.drawLine(
        Offset(180 + i * 36.0, 139),
        Offset(180 + i * 54.0, 180),
        faint,
      );
    }
    final rings = Paint()
      ..color = accent.withValues(alpha: .14)
      ..style = PaintingStyle.stroke;
    canvas.drawCircle(const Offset(236, 79), 62, rings);
    canvas.drawCircle(const Offset(236, 79), 70, rings);
    final twoWheeler =
        type == VehicleType.motorcycle ||
        type == VehicleType.scooter ||
        type == VehicleType.electricTwoWheeler;
    final scooter =
        type == VehicleType.scooter || type == VehicleType.electricTwoWheeler;
    final shape = twoWheeler
        ? (Path()
            ..moveTo(84, 119)
            ..quadraticBezierTo(102, 83, 130, 87)
            ..lineTo(161, 89)
            ..lineTo(scooter ? 179 : 177, scooter ? 107 : 72)
            ..lineTo(207, scooter ? 105 : 65)
            ..lineTo(238, 82)
            ..lineTo(254, 124)
            ..lineTo(219, 127)
            ..quadraticBezierTo(202, 109, 188, 123)
            ..lineTo(131, 129)
            ..close())
        : (Path()
            ..moveTo(31, 112)
            ..quadraticBezierTo(41, 98, 88, 92)
            ..lineTo(121, 62)
            ..quadraticBezierTo(137, 55, 198, 57)
            ..quadraticBezierTo(237, 58, 269, 87)
            ..lineTo(307, 98)
            ..quadraticBezierTo(329, 102, 332, 121)
            ..lineTo(328, 133)
            ..lineTo(29, 133)
            ..close());
    canvas.drawPath(
      shape,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            accent.withValues(alpha: .50),
            accent.withValues(alpha: .08),
          ],
        ).createShader(const Rect.fromLTWH(0, 52, 360, 100)),
    );
    canvas.drawPath(shape, line);
    if (twoWheeler) {
      canvas.drawPath(
        Path()
          ..moveTo(212, 54)
          ..lineTo(230, 54)
          ..lineTo(253, 131)
          ..moveTo(111, 129)
          ..lineTo(189, 126)
          ..lineTo(212, 90)
          ..lineTo(238, 82),
        line,
      );
    } else {
      final glass = Path()
        ..moveTo(104, 91)
        ..lineTo(132, 66)
        ..quadraticBezierTo(165, 61, 198, 64)
        ..quadraticBezierTo(227, 64, 251, 87)
        ..close();
      canvas.drawPath(glass, line);
      canvas.drawLine(const Offset(177, 64), const Offset(175, 127), faint);
      canvas.drawLine(const Offset(47, 112), const Offset(70, 108), line);
      canvas.drawLine(const Offset(292, 106), const Offset(321, 111), line);
      canvas.drawLine(const Offset(125, 109), const Offset(225, 109), faint);
    }
    for (final x in twoWheeler ? [108.0, 254.0] : [89.0, 275.0]) {
      final center = Offset(x, 131);
      canvas.drawCircle(center, 21, Paint()..color = const Color(0xFF142016));
      canvas.drawCircle(center, 21, line);
      canvas.drawCircle(center, 11, faint);
      canvas.drawCircle(center, 3, Paint()..color = accent);
      for (var i = 0; i < 5; i++) {
        final a = i * math.pi * 2 / 5;
        final d = Offset(math.cos(a), math.sin(a));
        canvas.drawLine(center + d * 4, center + d * 10, faint);
      }
    }
    if (type == VehicleType.electricCar ||
        type == VehicleType.electricTwoWheeler) {
      final bolt = Path()
        ..moveTo(291, 32)
        ..lineTo(305, 32)
        ..lineTo(297, 47)
        ..lineTo(307, 47)
        ..lineTo(287, 67)
        ..lineTo(292, 51)
        ..lineTo(283, 51)
        ..close();
      canvas.drawPath(bolt, Paint()..color = accent);
    }
  }

  @override
  bool shouldRepaint(_VehiclePainter oldDelegate) =>
      type != oldDelegate.type ||
      accent != oldDelegate.accent ||
      ink != oldDelegate.ink;
}

class PressScale extends StatefulWidget {
  const PressScale({super.key, required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  State<PressScale> createState() => _PressScaleState();
}

class _PressScaleState extends State<PressScale> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: BorderRadius.circular(GarageTheme.radius),
    onTap: widget.onTap,
    onHighlightChanged: (value) => setState(() => _pressed = value),
    child: AnimatedScale(
      scale: _pressed ? .97 : 1,
      duration: GarageTheme.motion(context, GarageTheme.short),
      child: widget.child,
    ),
  );
}
