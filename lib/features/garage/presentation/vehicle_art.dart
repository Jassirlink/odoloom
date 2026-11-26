import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../../core/domain/garage_repository.dart';
import '../../../core/services/attachment_store.dart';

class VehicleArt extends StatelessWidget {
  const VehicleArt({super.key, required this.vehicle});

  final Vehicle vehicle;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final art = RepaintBoundary(
      child: CustomPaint(
        painter: _VehicleOutline(
          vehicle.type,
          colors.primary,
          colors.outlineVariant,
        ),
        child: const SizedBox.expand(),
      ),
    );
    final path = vehicle.imagePath;
    if (path == null || !GetIt.I.isRegistered<AttachmentStore>()) return art;
    File file;
    try {
      file = GetIt.I<AttachmentStore>().resolve(path);
    } on Exception {
      return art;
    }
    return Image.file(
      file,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      cacheWidth: 900,
      errorBuilder: (_, _, _) => art,
    );
  }
}

class _VehicleOutline extends CustomPainter {
  const _VehicleOutline(this.type, this.accent, this.grid);

  final VehicleType type;
  final Color accent;
  final Color grid;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final factor = math.min(size.width / 360, size.height / 155);
    canvas.translate(
      (size.width - 360 * factor) / 2,
      (size.height - 155 * factor) / 2,
    );
    canvas.scale(factor);

    final guide = Paint()..color = grid;
    for (var i = 1; i <= 8; i++) {
      final x = 40.0 * i;
      canvas.drawLine(Offset(x, 14), Offset(x, 141), guide);
    }
    for (final y in [27.0, 62.0, 97.0, 132.0]) {
      canvas.drawLine(Offset(22, y), Offset(338, y), guide);
    }
    final paint = Paint()
      ..color = accent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    switch (type) {
      case VehicleType.motorcycle:
      case VehicleType.scooter:
      case VehicleType.electricTwoWheeler:
        _twoWheels(canvas, paint);
      case VehicleType.car:
      case VehicleType.electricCar:
      case VehicleType.other:
        _fourWheels(canvas, paint);
    }

    if (type == VehicleType.electricCar ||
        type == VehicleType.electricTwoWheeler) {
      canvas.drawPath(
        Path()
          ..moveTo(186, 78)
          ..lineTo(174, 91)
          ..lineTo(184, 91)
          ..lineTo(177, 104),
        paint,
      );
    }
  }

  void _fourWheels(Canvas canvas, Paint paint) {
    final other = type == VehicleType.other;
    final silhouette = Path()
      ..moveTo(38, 113)
      ..quadraticBezierTo(35, 102, 42, 87)
      ..quadraticBezierTo(60, 73, 102, 72)
      ..lineTo(other ? 125 : 138, other ? 38 : 47)
      ..quadraticBezierTo(174, other ? 26 : 29, 231, other ? 38 : 47)
      ..lineTo(265, 72)
      ..quadraticBezierTo(308, 74, 323, 91)
      ..lineTo(329, 111)
      ..lineTo(290, 115)
      ..moveTo(244, 115)
      ..lineTo(117, 115)
      ..moveTo(72, 115)
      ..lineTo(38, 113);
    canvas.drawPath(silhouette, paint);
    canvas.drawPath(
      Path()
        ..moveTo(119, 73)
        ..lineTo(148, 51)
        ..lineTo(225, 51)
        ..lineTo(250, 74)
        ..close(),
      paint,
    );
    canvas.drawLine(const Offset(191, 52), const Offset(201, 73), paint);
    canvas.drawLine(const Offset(50, 90), const Offset(77, 86), paint);
    canvas.drawLine(const Offset(295, 86), const Offset(316, 93), paint);
    for (final wheel in [const Offset(95, 112), const Offset(267, 112)]) {
      canvas.drawCircle(wheel, 20, paint);
      canvas.drawCircle(wheel, 9, paint);
    }
  }

  void _twoWheels(Canvas canvas, Paint paint) {
    const rear = Offset(109, 109);
    const front = Offset(257, 109);
    final lowFrame =
        type == VehicleType.scooter || type == VehicleType.electricTwoWheeler;
    for (final wheel in [rear, front]) {
      canvas.drawCircle(wheel, 24, paint);
      canvas.drawCircle(wheel, 14, paint);
    }
    canvas.drawPath(
      Path()
        ..moveTo(88, 77)
        ..quadraticBezierTo(121, 66, 156, 74)
        ..lineTo(lowFrame ? 163 : 175, lowFrame ? 107 : 87)
        ..lineTo(lowFrame ? 208 : 220, lowFrame ? 107 : 92)
        ..lineTo(226, 55)
        ..lineTo(215, 41)
        ..lineTo(198, 41)
        ..moveTo(226, 55)
        ..lineTo(front.dx, front.dy)
        ..moveTo(rear.dx, rear.dy)
        ..lineTo(149, 104)
        ..lineTo(143, 74),
      paint,
    );
    if (!lowFrame) {
      canvas.drawPath(
        Path()
          ..moveTo(147, 74)
          ..quadraticBezierTo(179, 52, 222, 73)
          ..lineTo(197, 88)
          ..close(),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_VehicleOutline oldDelegate) =>
      oldDelegate.type != type ||
      oldDelegate.accent != accent ||
      oldDelegate.grid != grid;
}
