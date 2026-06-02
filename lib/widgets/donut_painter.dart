import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:team_attendance/constants/colors.dart';

class DonutPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2, cy = size.height / 2;
    const r = 34.0, sw = 13.0, total = 18.0;
    final segs = [
      (15 / total, AppColors.green),
      (3 / total, AppColors.red),
      (2 / total, AppColors.blue),
      (2 / total, AppColors.amber),
    ];
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = sw
      ..strokeCap = StrokeCap.butt;
    double a = -math.pi / 2;
    for (final s in segs) {
      p.color = s.$2;
      canvas.drawArc(
        Rect.fromCircle(center: Offset(cx, cy), radius: r),
        a,
        s.$1 * 2 * math.pi - .06,
        false,
        p,
      );
      a += s.$1 * 2 * math.pi;
    }

    void drawText(String t, double fs, FontWeight fw, Color fc, double dy) {
      final tp = TextPainter(
        text: TextSpan(
          text: t,
          style: TextStyle(fontSize: fs, fontWeight: fw, color: fc),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(cx - tp.width / 2, cy + dy));
    }

    drawText('18', 15, FontWeight.w700, AppColors.text1, -14);
    drawText('Total', 9, FontWeight.w400, AppColors.text2, 2);
  }

  @override
  bool shouldRepaint(_) => false;
}
