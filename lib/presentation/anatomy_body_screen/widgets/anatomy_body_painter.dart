import 'package:anatomyapp/core/model/anatomy_body_model.dart';
import 'package:flutter/material.dart';

class AnatomyPainter extends CustomPainter {
  final List<BodyPart> parts;
  final String? selectedId;
  final Size canvasSize;

  AnatomyPainter(this.parts, this.selectedId, this.canvasSize);

  @override
  void paint(Canvas canvas, Size size) {
    if (parts.isEmpty) return;

    // پیدا کردن bounds کل pathها
    Rect bounds = parts
        .map((p) => p.path.getBounds())
        .reduce((value, element) => value.expandToInclude(element));

    // scale و offset برای وسط صفحه
    final scale = 0.8 * (canvasSize.width / bounds.width).clamp(0.0, 1.0);
    final offset = Offset(
      canvasSize.width / 2 - (bounds.width / 2 + bounds.left) * scale,
      canvasSize.height / 2 - (bounds.height / 2 + bounds.top) * scale,
    );

    canvas.save();
    canvas.translate(offset.dx, offset.dy);
    canvas.scale(scale);

    for (var part in parts) {
      final paint = Paint()
        ..color = part.id == selectedId ? Colors.red.withOpacity(0.6) : Colors.grey.withOpacity(0.3)
        ..style = PaintingStyle.fill;

      canvas.drawPath(part.path, paint);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant AnatomyPainter oldDelegate) {
    return oldDelegate.parts != parts || oldDelegate.selectedId != selectedId;
  }
}