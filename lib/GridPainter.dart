import 'package:flutter/material.dart';
import 'package:lcd_sim/lcdBuffer.dart';

class BoolGridPainter extends CustomPainter {
  final Lcdbuffer lcdbuffer;
  final double cellSize;
  final Color trueColor;
  final Color falseColor;
  final Color borderColor;

  BoolGridPainter({
    required this.lcdbuffer,
    this.cellSize = 20.0,
    this.trueColor = Colors.black,
    this.falseColor = Colors.white,
    this.borderColor = Colors.grey,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final borderPaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = borderColor
      ..strokeWidth = 1;

    for (int r = 0; r < lcdbuffer.rows; r++) {
      for (int c = 0; c < lcdbuffer.cols; c++) {
        final x = c * cellSize;
        final y = r * cellSize;

        final rect = Rect.fromLTWH(x, y, cellSize, cellSize);

        paint.color = lcdbuffer.get(r, c) ? trueColor : falseColor;
        canvas.drawRect(rect, paint);
        canvas.drawRect(rect, borderPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant BoolGridPainter oldDelegate) {
    return oldDelegate.lcdbuffer != lcdbuffer;
  }
}
