import 'package:material_ui/material_ui.dart';

/// The small chevron used on rows and buttons.
///
/// It points left in the app's own artwork; [flip] mirrors it to point right.
class Chevron extends StatelessWidget {
  const Chevron({super.key, this.size = 18, this.flip = false, this.color});

  final double size;
  final bool flip;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final Widget icon = CustomPaint(
      size: Size.square(size),
      painter: _ChevronPainter(
        color ?? IconTheme.of(context).color ?? Colors.black,
      ),
    );
    if (!flip) {
      return icon;
    }
    return Transform.scale(scaleX: -1, child: icon);
  }
}

class _ChevronPainter extends CustomPainter {
  _ChevronPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final double scale = size.width / 24;
    final Path path = Path()
      ..moveTo(15 * scale, 5 * scale)
      ..lineTo(8 * scale, 12 * scale)
      ..lineTo(15 * scale, 19 * scale);
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4 * scale
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(_ChevronPainter oldDelegate) => oldDelegate.color != color;
}
