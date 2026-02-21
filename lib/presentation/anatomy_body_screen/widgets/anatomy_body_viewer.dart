import 'package:anatomyapp/core/model/anatomy_body_model.dart';
import 'package:anatomyapp/presentation/anatomy_body_screen/widgets/anatomy_body_painter.dart';
import 'package:flutter/material.dart';

class AnatomyViewer extends StatelessWidget {
  final List<BodyPart> parts;
  final String? selectedId;
  final void Function(String id) onPartSelected;

  const AnatomyViewer({
    super.key,
    required this.parts,
    this.selectedId,
    required this.onPartSelected,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final canvasSize = Size(constraints.maxWidth, constraints.maxHeight);

      return GestureDetector(
        onTapUp: (details) {
          final localPos = details.localPosition;

          // scale و offset باید مثل Painter باشه
          if (parts.isEmpty) return;
          Rect bounds = parts
              .map((p) => p.path.getBounds())
              .reduce((a, b) => a.expandToInclude(b));
          final scale = 0.8 * (canvasSize.width / bounds.width).clamp(0.0, 1.0);
          final offset = Offset(
            canvasSize.width / 2 - (bounds.width / 2 + bounds.left) * scale,
            canvasSize.height / 2 - (bounds.height / 2 + bounds.top) * scale,
          );
          final transformedPos = (localPos - offset) / scale;

          for (var part in parts) {
            if (part.path.contains(transformedPos)) {
              onPartSelected(part.id);
              break;
            }
          }
        },
        child: CustomPaint(
          size: canvasSize,
          painter: AnatomyPainter(parts, selectedId, canvasSize),
        ),
      );
    });
  }
}