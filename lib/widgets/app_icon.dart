// Vector icon set for the app.
//
// Every icon in the original design is an SVG built from paths, circles and
// rounded rectangles. They are reproduced here as Flutter Path objects so the
// icons stay sharp at any size and can be tinted with the surrounding colour,
// with no image assets and no extra packages.

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Names of the icons used across the app.
enum AppIconName {
  people,
  heart,
  calendar,
  puzzle,
  trophy,
  user,
  home,
  bell,
  more,
  gear,
  pen,
  mail,
  question,
  book,
  headset,
  lock,
  star,
  bed,
  school,
  food,
  door,
  plus,
  check,
  smiley,
  brain,
  minusCircle,
  dotCircle,
}

/// The drawing box of each icon inside a 24x24 grid.
const Map<AppIconName, List<double>> _viewBoxes = {
  AppIconName.people: [2.02, 4.18, 18.76, 15.16],
  AppIconName.heart: [3.22, 5.14, 17.44, 15.52],
  AppIconName.calendar: [1.78, 1.78, 20.32, 19.72],
  AppIconName.puzzle: [4.18, 1.18, 18.52, 18.52],
  AppIconName.trophy: [2.5, 3.1, 18.88, 18.28],
  AppIconName.user: [4.18, 3.58, 15.52, 17.2],
  AppIconName.home: [2.98, 2.74, 17.92, 18.76],
  AppIconName.bell: [4.18, 2.74, 15.52, 16.96],
  AppIconName.more: [2.86, 9.46, 18.16, 4.96],
  AppIconName.gear: [1.06, 1.06, 21.76, 21.76],
  AppIconName.pen: [3.58, 3.82, 16.48, 16.72],
  AppIconName.mail: [2.4, 5.2, 19.2, 13.6],
  AppIconName.question: [1.54, 1.54, 20.8, 20.8],
  AppIconName.book: [0, 0, 24, 24],
  AppIconName.headset: [1.78, 4.06, 20.32, 19.24],
  AppIconName.lock: [4.18, 2.5, 15.52, 18.28],
  AppIconName.star: [2.26, 2.5, 19.36, 18.64],
  AppIconName.bed: [2.26, 5.5, 19.24, 12.88],
  AppIconName.school: [2.5, 2.38, 18.88, 18.64],
  AppIconName.food: [5.14, 1.54, 15.16, 20.8],
  AppIconName.door: [5.5, 2.5, 12.88, 18.88],
  AppIconName.plus: [3.58, 3.58, 16.72, 16.72],
  AppIconName.check: [3.94, 5.02, 16, 12.4],
  AppIconName.smiley: [1.3, 1.3, 21.28, 21.28],
  AppIconName.brain: [2.38, 3.22, 19.12, 15.04],
  AppIconName.minusCircle: [1.42, 1.42, 21.04, 21.04],
  AppIconName.dotCircle: [1.42, 1.42, 21.04, 21.04],
};

/// An icon drawn from the app's own vector artwork.
///
/// [height] is the drawn height in logical pixels; the width follows the
/// icon's own proportions, exactly like the original SVG.
class AppIcon extends StatelessWidget {
  const AppIcon(
    this.name, {
    super.key,
    this.height = 22,
    this.color = const Color(0xFF25324B),
  });

  final AppIconName name;
  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final box = _viewBoxes[name]!;
    final width = box[3] == 0 ? height : height * box[2] / box[3];
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(painter: _IconPainter(name, color)),
    );
  }
}

class _IconPainter extends CustomPainter {
  _IconPainter(this.name, this.color);

  final AppIconName name;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final box = _viewBoxes[name]!;
    final scale = math.min(size.width / box[2], size.height / box[3]);
    canvas.save();
    canvas.translate(
      (size.width - box[2] * scale) / 2 - box[0] * scale,
      (size.height - box[3] * scale) / 2 - box[1] * scale,
    );
    canvas.scale(scale, scale);
    _draw(name, canvas, color);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_IconPainter old) =>
      old.name != name || old.color != color;
}

Paint _fill(Color color) => Paint()
  ..color = color
  ..isAntiAlias = true;

Paint _stroke(Color color, double width) => Paint()
  ..color = color
  ..isAntiAlias = true
  ..style = PaintingStyle.stroke
  ..strokeWidth = width
  ..strokeCap = StrokeCap.round
  ..strokeJoin = StrokeJoin.round;

void _draw(AppIconName name, Canvas canvas, Color color) {
  switch (name) {
    case AppIconName.people:
      _drawPeople(canvas, color);
      break;
    case AppIconName.heart:
      _drawHeart(canvas, color);
      break;
    case AppIconName.calendar:
      _drawCalendar(canvas, color);
      break;
    case AppIconName.puzzle:
      _drawPuzzle(canvas, color);
      break;
    case AppIconName.trophy:
      _drawTrophy(canvas, color);
      break;
    case AppIconName.user:
      _drawUser(canvas, color);
      break;
    case AppIconName.home:
      _drawHome(canvas, color);
      break;
    case AppIconName.bell:
      _drawBell(canvas, color);
      break;
    case AppIconName.more:
      _drawMore(canvas, color);
      break;
    case AppIconName.gear:
      _drawGear(canvas, color);
      break;
    case AppIconName.pen:
      _drawPen(canvas, color);
      break;
    case AppIconName.mail:
      _drawMail(canvas, color);
      break;
    case AppIconName.question:
      _drawQuestion(canvas, color);
      break;
    case AppIconName.book:
      _drawBook(canvas, color);
      break;
    case AppIconName.headset:
      _drawHeadset(canvas, color);
      break;
    case AppIconName.lock:
      _drawLock(canvas, color);
      break;
    case AppIconName.star:
      _drawStar(canvas, color);
      break;
    case AppIconName.bed:
      _drawBed(canvas, color);
      break;
    case AppIconName.school:
      _drawSchool(canvas, color);
      break;
    case AppIconName.food:
      _drawFood(canvas, color);
      break;
    case AppIconName.door:
      _drawDoor(canvas, color);
      break;
    case AppIconName.plus:
      _drawPlus(canvas, color);
      break;
    case AppIconName.check:
      _drawCheck(canvas, color);
      break;
    case AppIconName.smiley:
      _drawSmiley(canvas, color);
      break;
    case AppIconName.brain:
      _drawBrain(canvas, color);
      break;
    case AppIconName.minusCircle:
      _drawMinusCircle(canvas, color);
      break;
    case AppIconName.dotCircle:
      _drawDotCircle(canvas, color);
      break;
  }
}

void _drawPeople(Canvas canvas, Color color) {
  canvas.drawCircle(const Offset(8.5, 8), 3.4, _fill(color));
  canvas.drawCircle(const Offset(16.5, 9.5), 2.6, _fill(color));
  final path2 = Path();
  path2.moveTo(2.5, 19);
  path2.cubicTo(2.5, 15.6, 5.2, 13.4, 8.5, 13.4);
  path2.cubicTo(11.8, 13.4, 14.5, 15.6, 14.5, 19);
  path2.close();
  canvas.drawPath(path2, _fill(color));
  final path3 = Path();
  path3.moveTo(15, 13.6);
  path3.cubicTo(18, 13.7, 20.5, 15.7, 20.5, 19);
  path3.lineTo(16.3, 19);
  path3.cubicTo(16.3, 16.8, 15.8, 15, 15, 13.6);
  path3.close();
  canvas.drawPath(path3, _fill(color));
}

void _drawHeart(Canvas canvas, Color color) {
  final path0 = Path();
  path0.moveTo(12, 20.4);
  path0.lineTo(4.9, 13.3);
  path0.arcToPoint(
    const Offset(11.4, 6.8),
    radius: const Radius.elliptical(4.6, 4.6),
    largeArc: false,
    clockwise: true,
  );
  path0.lineTo(12, 7.4);
  path0.lineTo(12.6, 6.8);
  path0.arcToPoint(
    const Offset(19.1, 13.3),
    radius: const Radius.elliptical(4.6, 4.6),
    largeArc: false,
    clockwise: true,
  );
  path0.close();
  canvas.drawPath(path0, _fill(color));
}

void _drawCalendar(Canvas canvas, Color color) {
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(6.2, 2.2, 2.9, 4.8),
      const Radius.circular(1.45),
    ),
    _fill(color),
  );
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(14.9, 2.2, 2.9, 4.8),
      const Radius.circular(1.45),
    ),
    _fill(color),
  );
  final path2 = Path();
  path2.fillType = PathFillType.evenOdd;
  path2.moveTo(4.9, 4.5);
  path2.lineTo(19.1, 4.5);
  path2.arcToPoint(
    const Offset(21.7, 7.1),
    radius: const Radius.elliptical(2.6, 2.6),
    largeArc: false,
    clockwise: true,
  );
  path2.lineTo(21.7, 18.6);
  path2.arcToPoint(
    const Offset(19.1, 21.2),
    radius: const Radius.elliptical(2.6, 2.6),
    largeArc: false,
    clockwise: true,
  );
  path2.lineTo(4.9, 21.2);
  path2.arcToPoint(
    const Offset(2.3, 18.6),
    radius: const Radius.elliptical(2.6, 2.6),
    largeArc: false,
    clockwise: true,
  );
  path2.lineTo(2.3, 7.1);
  path2.arcToPoint(
    const Offset(4.9, 4.5),
    radius: const Radius.elliptical(2.6, 2.6),
    largeArc: false,
    clockwise: true,
  );
  path2.close();
  path2.moveTo(2.3, 10.2);
  path2.lineTo(21.7, 10.2);
  path2.lineTo(21.7, 12);
  path2.lineTo(2.3, 12);
  path2.close();
  path2.moveTo(6.7, 13.4);
  path2.arcToPoint(
    const Offset(6.7, 15.7),
    radius: const Radius.elliptical(1.15, 1.15),
    largeArc: true,
    clockwise: false,
  );
  path2.arcToPoint(
    const Offset(6.7, 13.4),
    radius: const Radius.elliptical(1.15, 1.15),
    largeArc: true,
    clockwise: false,
  );
  path2.close();
  path2.moveTo(12, 13.4);
  path2.arcToPoint(
    const Offset(12, 15.7),
    radius: const Radius.elliptical(1.15, 1.15),
    largeArc: true,
    clockwise: false,
  );
  path2.arcToPoint(
    const Offset(12, 13.4),
    radius: const Radius.elliptical(1.15, 1.15),
    largeArc: true,
    clockwise: false,
  );
  path2.close();
  path2.moveTo(17.3, 13.4);
  path2.arcToPoint(
    const Offset(17.3, 15.7),
    radius: const Radius.elliptical(1.15, 1.15),
    largeArc: true,
    clockwise: false,
  );
  path2.arcToPoint(
    const Offset(17.3, 13.4),
    radius: const Radius.elliptical(1.15, 1.15),
    largeArc: true,
    clockwise: false,
  );
  path2.close();
  path2.moveTo(6.7, 17);
  path2.arcToPoint(
    const Offset(6.7, 19.3),
    radius: const Radius.elliptical(1.15, 1.15),
    largeArc: true,
    clockwise: false,
  );
  path2.arcToPoint(
    const Offset(6.7, 17),
    radius: const Radius.elliptical(1.15, 1.15),
    largeArc: true,
    clockwise: false,
  );
  path2.close();
  path2.moveTo(12, 17);
  path2.arcToPoint(
    const Offset(12, 19.3),
    radius: const Radius.elliptical(1.15, 1.15),
    largeArc: true,
    clockwise: false,
  );
  path2.arcToPoint(
    const Offset(12, 17),
    radius: const Radius.elliptical(1.15, 1.15),
    largeArc: true,
    clockwise: false,
  );
  path2.close();
  path2.moveTo(17.3, 17);
  path2.arcToPoint(
    const Offset(17.3, 19.3),
    radius: const Radius.elliptical(1.15, 1.15),
    largeArc: true,
    clockwise: false,
  );
  path2.arcToPoint(
    const Offset(17.3, 17),
    radius: const Radius.elliptical(1.15, 1.15),
    largeArc: true,
    clockwise: false,
  );
  path2.close();
  canvas.drawPath(path2, _fill(color));
}

void _drawPuzzle(Canvas canvas, Color color) {
  final path0 = Path();
  path0.moveTo(4.6, 4.6);
  path0.lineTo(9.8, 4.6);
  path0.arcToPoint(
    const Offset(14.2, 4.6),
    radius: const Radius.elliptical(2.3, 2.3),
    largeArc: true,
    clockwise: true,
  );
  path0.lineTo(19.4, 4.6);
  path0.lineTo(19.4, 9.8);
  path0.arcToPoint(
    const Offset(19.4, 14.2),
    radius: const Radius.elliptical(2.3, 2.3),
    largeArc: true,
    clockwise: true,
  );
  path0.lineTo(19.4, 19.4);
  path0.lineTo(4.6, 19.4);
  path0.close();
  canvas.drawPath(path0, _fill(color));
}

void _drawTrophy(Canvas canvas, Color color) {
  final path0 = Path();
  path0.moveTo(7, 3.5);
  path0.lineTo(17, 3.5);
  path0.lineTo(17, 8.7);
  path0.arcToPoint(
    const Offset(7, 8.7),
    radius: const Radius.elliptical(5, 5),
    largeArc: false,
    clockwise: true,
  );
  path0.close();
  canvas.drawPath(path0, _fill(color));
  final path1 = Path();
  path1.moveTo(7, 5);
  path1.lineTo(4.4, 5);
  path1.arcToPoint(
    const Offset(7.6, 10),
    radius: const Radius.elliptical(3.2, 3.2),
    largeArc: false,
    clockwise: false,
  );
  canvas.drawPath(path1, _stroke(color, 1.8));
  final path2 = Path();
  path2.moveTo(17, 5);
  path2.lineTo(19.6, 5);
  path2.arcToPoint(
    const Offset(16.4, 10),
    radius: const Radius.elliptical(3.2, 3.2),
    largeArc: false,
    clockwise: true,
  );
  canvas.drawPath(path2, _stroke(color, 1.8));
  canvas.drawRect(const Rect.fromLTWH(10.6, 13.4, 2.8, 4), _fill(color));
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(7.4, 17.6, 9.2, 3.4),
      const Radius.circular(1.4),
    ),
    _fill(color),
  );
}

void _drawUser(Canvas canvas, Color color) {
  canvas.drawCircle(const Offset(12, 8), 4, _fill(color));
  final path1 = Path();
  path1.moveTo(4.6, 20.4);
  path1.cubicTo(4.6, 16.4, 7.9, 14, 12, 14);
  path1.cubicTo(16.1, 14, 19.4, 16.4, 19.4, 20.4);
  path1.close();
  canvas.drawPath(path1, _fill(color));
}

void _drawHome(Canvas canvas, Color color) {
  final path0 = Path();
  path0.moveTo(12, 3.2);
  path0.lineTo(3.4, 10.4);
  path0.lineTo(3.4, 20);
  path0.arcToPoint(
    const Offset(4.6, 21.2),
    radius: const Radius.elliptical(1.2, 1.2),
    largeArc: false,
    clockwise: false,
  );
  path0.lineTo(9.6, 21.2);
  path0.lineTo(9.6, 15);
  path0.lineTo(14.4, 15);
  path0.lineTo(14.4, 21.2);
  path0.lineTo(19.4, 21.2);
  path0.arcToPoint(
    const Offset(20.6, 20),
    radius: const Radius.elliptical(1.2, 1.2),
    largeArc: false,
    clockwise: false,
  );
  path0.lineTo(20.6, 10.4);
  path0.close();
  canvas.drawPath(path0, _fill(color));
}

void _drawBell(Canvas canvas, Color color) {
  final path0 = Path();
  path0.moveTo(12, 3.2);
  path0.arcToPoint(
    const Offset(6.4, 8.8),
    radius: const Radius.elliptical(5.6, 5.6),
    largeArc: false,
    clockwise: false,
  );
  path0.lineTo(6.4, 12.2);
  path0.lineTo(4.6, 16);
  path0.lineTo(19.4, 16);
  path0.lineTo(17.6, 12.2);
  path0.lineTo(17.6, 8.8);
  path0.arcToPoint(
    const Offset(12, 3.2),
    radius: const Radius.elliptical(5.6, 5.6),
    largeArc: false,
    clockwise: false,
  );
  path0.close();
  canvas.drawPath(path0, _fill(color));
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(9.6, 17, 4.8, 2.4),
      const Radius.circular(1.2),
    ),
    _fill(color),
  );
}

void _drawMore(Canvas canvas, Color color) {
  canvas.drawCircle(const Offset(5.4, 12), 2.1, _fill(color));
  canvas.drawCircle(const Offset(12, 12), 2.1, _fill(color));
  canvas.drawCircle(const Offset(18.6, 12), 2.1, _fill(color));
}

void _drawGear(Canvas canvas, Color color) {
  canvas.drawCircle(const Offset(12, 12), 6.5, _stroke(color, 4.6));
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(10.3, 1.5, 3.4, 4.8),
      const Radius.circular(1.2),
    ),
    _fill(color),
  );
  canvas.save();
  canvas.translate(12, 12);
  canvas.rotate(45 * math.pi / 180);
  canvas.translate(-12, -12);
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(10.3, 1.5, 3.4, 4.8),
      const Radius.circular(1.2),
    ),
    _fill(color),
  );
  canvas.restore();
  canvas.save();
  canvas.translate(12, 12);
  canvas.rotate(90 * math.pi / 180);
  canvas.translate(-12, -12);
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(10.3, 1.5, 3.4, 4.8),
      const Radius.circular(1.2),
    ),
    _fill(color),
  );
  canvas.restore();
  canvas.save();
  canvas.translate(12, 12);
  canvas.rotate(135 * math.pi / 180);
  canvas.translate(-12, -12);
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(10.3, 1.5, 3.4, 4.8),
      const Radius.circular(1.2),
    ),
    _fill(color),
  );
  canvas.restore();
  canvas.save();
  canvas.translate(12, 12);
  canvas.rotate(180 * math.pi / 180);
  canvas.translate(-12, -12);
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(10.3, 1.5, 3.4, 4.8),
      const Radius.circular(1.2),
    ),
    _fill(color),
  );
  canvas.restore();
  canvas.save();
  canvas.translate(12, 12);
  canvas.rotate(225 * math.pi / 180);
  canvas.translate(-12, -12);
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(10.3, 1.5, 3.4, 4.8),
      const Radius.circular(1.2),
    ),
    _fill(color),
  );
  canvas.restore();
  canvas.save();
  canvas.translate(12, 12);
  canvas.rotate(270 * math.pi / 180);
  canvas.translate(-12, -12);
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(10.3, 1.5, 3.4, 4.8),
      const Radius.circular(1.2),
    ),
    _fill(color),
  );
  canvas.restore();
  canvas.save();
  canvas.translate(12, 12);
  canvas.rotate(315 * math.pi / 180);
  canvas.translate(-12, -12);
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(10.3, 1.5, 3.4, 4.8),
      const Radius.circular(1.2),
    ),
    _fill(color),
  );
  canvas.restore();
}

void _drawPen(Canvas canvas, Color color) {
  final path0 = Path();
  path0.moveTo(4, 20.2);
  path0.lineTo(5, 15.6);
  path0.lineTo(15.8, 4.8);
  path0.arcToPoint(
    const Offset(18.6, 4.8),
    radius: const Radius.elliptical(2, 2),
    largeArc: false,
    clockwise: true,
  );
  path0.lineTo(19.2, 5.4);
  path0.arcToPoint(
    const Offset(19.2, 8.2),
    radius: const Radius.elliptical(2, 2),
    largeArc: false,
    clockwise: true,
  );
  path0.lineTo(8.6, 19.2);
  path0.close();
  canvas.drawPath(path0, _fill(color));
  final path1 = Path();
  path1.moveTo(14.4, 6.2);
  path1.lineTo(17.8, 9.6);
  canvas.drawPath(path1, _stroke(color.withValues(alpha: 0.5), 1.4));
}

void _drawMail(Canvas canvas, Color color) {
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(2.4, 5.2, 19.2, 13.6),
      const Radius.circular(3),
    ),
    _fill(color),
  );
  final path1 = Path();
  path1.moveTo(3.4, 6.6);
  path1.lineTo(12, 13);
  path1.lineTo(20.6, 6.6);
  canvas.drawPath(path1, _stroke(color, 1.9));
}

void _drawQuestion(Canvas canvas, Color color) {
  canvas.drawCircle(const Offset(12, 12), 9, _stroke(color, 2));
  final path1 = Path();
  path1.moveTo(9.4, 9.4);
  path1.arcToPoint(
    const Offset(13, 11.9),
    radius: const Radius.elliptical(2.7, 2.7),
    largeArc: true,
    clockwise: true,
  );
  path1.cubicTo(12.2, 12.2, 11.8, 12.9, 11.8, 13.8);
  canvas.drawPath(path1, _stroke(color, 2));
  canvas.drawCircle(const Offset(11.8, 16.8), 1.2, _fill(color));
}

void _drawBook(Canvas canvas, Color color) {
  final path0 = Path();
  path0.moveTo(4, 5.2);
  path0.arcToPoint(
    const Offset(5.6, 3.6),
    radius: const Radius.elliptical(1.6, 1.6),
    largeArc: false,
    clockwise: true,
  );
  path0.lineTo(11, 3.6);
  path0.lineTo(11, 20);
  path0.lineTo(5.6, 20);
  path0.arcToPoint(
    const Offset(4, 21.6),
    radius: const Radius.elliptical(1.6, 1.6),
    largeArc: false,
    clockwise: false,
  );
  path0.close();
  canvas.drawPath(path0, _fill(color));
  final path1 = Path();
  path1.moveTo(20, 5.2);
  path1.arcToPoint(
    const Offset(18.4, 3.6),
    radius: const Radius.elliptical(1.6, 1.6),
    largeArc: false,
    clockwise: false,
  );
  path1.lineTo(13, 3.6);
  path1.lineTo(13, 20);
  path1.lineTo(18.4, 20);
  path1.arcToPoint(
    const Offset(20, 21.6),
    radius: const Radius.elliptical(1.6, 1.6),
    largeArc: false,
    clockwise: true,
  );
  path1.close();
  canvas.drawPath(path1, _fill(color.withValues(alpha: 0.65)));
}

void _drawHeadset(Canvas canvas, Color color) {
  final path0 = Path();
  path0.moveTo(4.2, 13.4);
  path0.arcToPoint(
    const Offset(19.8, 13.4),
    radius: const Radius.elliptical(7.8, 7.8),
    largeArc: false,
    clockwise: true,
  );
  canvas.drawPath(path0, _stroke(color, 2.2));
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(2.2, 12.2, 4.4, 7),
      const Radius.circular(2.2),
    ),
    _fill(color),
  );
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(17.4, 12.2, 4.4, 7),
      const Radius.circular(2.2),
    ),
    _fill(color),
  );
  final path3 = Path();
  path3.moveTo(19.6, 19.4);
  path3.cubicTo(19.6, 21.2, 18, 22, 16.2, 22);
  canvas.drawPath(path3, _stroke(color, 2));
}

void _drawLock(Canvas canvas, Color color) {
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(4.6, 10, 14.8, 10.4),
      const Radius.circular(2.6),
    ),
    _fill(color),
  );
  final path1 = Path();
  path1.moveTo(8.4, 10);
  path1.lineTo(8.4, 7.6);
  path1.arcToPoint(
    const Offset(15.6, 7.6),
    radius: const Radius.elliptical(3.6, 3.6),
    largeArc: false,
    clockwise: true,
  );
  path1.lineTo(15.6, 10);
  canvas.drawPath(path1, _stroke(color, 2));
}

void _drawStar(Canvas canvas, Color color) {
  final path0 = Path();
  path0.moveTo(12, 2.8);
  path0.lineTo(14.9, 8.8);
  path0.lineTo(21.4, 9.7);
  path0.lineTo(16.7, 14.3);
  path0.lineTo(17.8, 20.8);
  path0.lineTo(12, 17.7);
  path0.lineTo(6.2, 20.8);
  path0.lineTo(7.3, 14.3);
  path0.lineTo(2.6, 9.7);
  path0.lineTo(9.1, 8.8);
  path0.close();
  canvas.drawPath(path0, _fill(color));
}

void _drawBed(Canvas canvas, Color color) {
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(2.8, 11.4, 18.4, 6.6),
      const Radius.circular(2),
    ),
    _fill(color),
  );
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(4.6, 8.4, 6, 3.4),
      const Radius.circular(1.6),
    ),
    _fill(color),
  );
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(2.8, 6, 2.2, 12),
      const Radius.circular(1.1),
    ),
    _fill(color),
  );
}

void _drawSchool(Canvas canvas, Color color) {
  final path0 = Path();
  path0.moveTo(12, 2.8);
  path0.lineTo(21, 8);
  path0.lineTo(21, 10.4);
  path0.lineTo(3, 10.4);
  path0.lineTo(3, 8);
  path0.close();
  canvas.drawPath(path0, _fill(color));
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(5, 11.4, 14, 9.2),
      const Radius.circular(1.6),
    ),
    _fill(color),
  );
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(10.4, 14, 3.2, 6.6),
      const Radius.circular(1),
    ),
    _fill(const Color(0xFFFFFFFF).withValues(alpha: 0.85)),
  );
}

void _drawFood(Canvas canvas, Color color) {
  final path0 = Path();
  path0.moveTo(6.6, 3);
  path0.lineTo(6.6, 10.4);
  path0.arcToPoint(
    const Offset(10.6, 10.4),
    radius: const Radius.elliptical(2, 2),
    largeArc: false,
    clockwise: false,
  );
  path0.lineTo(10.6, 3);
  canvas.drawPath(path0, _stroke(color, 1.9));
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(7.6, 11, 2, 10),
      const Radius.circular(1),
    ),
    _fill(color),
  );
  final path2 = Path();
  path2.moveTo(16.4, 3);
  path2.cubicTo(18.2, 4.6, 19, 6.6, 19, 9.2);
  path2.cubicTo(19, 11.2, 18, 12.4, 16.4, 12.8);
  path2.lineTo(16.4, 21);
  canvas.drawPath(path2, _stroke(color, 1.9));
}

void _drawDoor(Canvas canvas, Color color) {
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(6, 3, 12, 18),
      const Radius.circular(1.8),
    ),
    _fill(color),
  );
  canvas.drawCircle(
    const Offset(14.6, 12),
    1.3,
    _fill(const Color(0xFFFFFFFF)),
  );
}

void _drawPlus(Canvas canvas, Color color) {
  final path0 = Path();
  path0.moveTo(10.8, 4);
  path0.lineTo(13.2, 4);
  path0.lineTo(13.2, 10.8);
  path0.lineTo(20, 10.8);
  path0.lineTo(20, 13.2);
  path0.lineTo(13.2, 13.2);
  path0.lineTo(13.2, 20);
  path0.lineTo(10.8, 20);
  path0.lineTo(10.8, 13.2);
  path0.lineTo(4, 13.2);
  path0.lineTo(4, 10.8);
  path0.lineTo(10.8, 10.8);
  path0.close();
  canvas.drawPath(path0, _fill(color));
}

void _drawCheck(Canvas canvas, Color color) {
  final path0 = Path();
  path0.moveTo(9.6, 17.2);
  path0.lineTo(4.4, 12);
  path0.lineTo(6.2, 10.2);
  path0.lineTo(9.6, 13.6);
  path0.lineTo(17.8, 5.4);
  path0.lineTo(19.6, 7.2);
  path0.close();
  canvas.drawPath(path0, _fill(color));
}

void _drawSmiley(Canvas canvas, Color color) {
  canvas.drawCircle(const Offset(12, 12), 9.2, _stroke(color, 2));
  canvas.drawCircle(const Offset(8.8, 9.8), 1.4, _fill(color));
  canvas.drawCircle(const Offset(15.2, 9.8), 1.4, _fill(color));
  final path3 = Path();
  path3.moveTo(7.6, 13.6);
  path3.arcToPoint(
    const Offset(16.4, 13.6),
    radius: const Radius.elliptical(4.7, 4.7),
    largeArc: false,
    clockwise: false,
  );
  canvas.drawPath(path3, _stroke(color, 2));
}

void _drawBrain(Canvas canvas, Color color) {
  final path0 = Path();
  path0.fillType = PathFillType.evenOdd;
  path0.moveTo(11.2, 4.2);
  path0.cubicTo(9.3, 3, 7, 3.9, 6.4, 5.9);
  path0.cubicTo(4.9, 6.3, 3.9, 7.7, 4, 9.3);
  path0.cubicTo(3, 10.1, 2.6, 11.4, 3, 12.6);
  path0.cubicTo(3.4, 13.8, 4.4, 14.7, 5.7, 14.9);
  path0.cubicTo(5.9, 16.6, 7.4, 17.9, 9.2, 17.9);
  path0.cubicTo(10, 17.9, 10.7, 17.6, 11.2, 17.1);
  path0.close();
  path0.moveTo(7.5, 8.7);
  path0.arcToPoint(
    const Offset(7.5, 10.6),
    radius: const Radius.elliptical(0.95, 0.95),
    largeArc: true,
    clockwise: false,
  );
  path0.arcToPoint(
    const Offset(7.5, 8.7),
    radius: const Radius.elliptical(0.95, 0.95),
    largeArc: true,
    clockwise: false,
  );
  path0.close();
  path0.moveTo(9.4, 12.8);
  path0.arcToPoint(
    const Offset(9.4, 14.7),
    radius: const Radius.elliptical(0.95, 0.95),
    largeArc: true,
    clockwise: false,
  );
  path0.arcToPoint(
    const Offset(9.4, 12.8),
    radius: const Radius.elliptical(0.95, 0.95),
    largeArc: true,
    clockwise: false,
  );
  path0.close();
  canvas.drawPath(path0, _fill(color));
  canvas.save();
  canvas.translate(24, 0);
  canvas.scale(-1, 1);
  final path1 = Path();
  path1.fillType = PathFillType.evenOdd;
  path1.moveTo(11.2, 4.2);
  path1.cubicTo(9.3, 3, 7, 3.9, 6.4, 5.9);
  path1.cubicTo(4.9, 6.3, 3.9, 7.7, 4, 9.3);
  path1.cubicTo(3, 10.1, 2.6, 11.4, 3, 12.6);
  path1.cubicTo(3.4, 13.8, 4.4, 14.7, 5.7, 14.9);
  path1.cubicTo(5.9, 16.6, 7.4, 17.9, 9.2, 17.9);
  path1.cubicTo(10, 17.9, 10.7, 17.6, 11.2, 17.1);
  path1.close();
  path1.moveTo(7.5, 8.7);
  path1.arcToPoint(
    const Offset(7.5, 10.6),
    radius: const Radius.elliptical(0.95, 0.95),
    largeArc: true,
    clockwise: false,
  );
  path1.arcToPoint(
    const Offset(7.5, 8.7),
    radius: const Radius.elliptical(0.95, 0.95),
    largeArc: true,
    clockwise: false,
  );
  path1.close();
  path1.moveTo(9.4, 12.8);
  path1.arcToPoint(
    const Offset(9.4, 14.7),
    radius: const Radius.elliptical(0.95, 0.95),
    largeArc: true,
    clockwise: false,
  );
  path1.arcToPoint(
    const Offset(9.4, 12.8),
    radius: const Radius.elliptical(0.95, 0.95),
    largeArc: true,
    clockwise: false,
  );
  path1.close();
  canvas.drawPath(path1, _fill(color));
  canvas.restore();
}

void _drawMinusCircle(Canvas canvas, Color color) {
  canvas.drawCircle(const Offset(12, 12), 9, _stroke(color, 2.2));
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTWH(7.4, 10.7, 9.2, 2.6),
      const Radius.circular(1.3),
    ),
    _fill(color),
  );
}

void _drawDotCircle(Canvas canvas, Color color) {
  canvas.drawCircle(const Offset(12, 12), 9, _stroke(color, 2.2));
  canvas.drawCircle(const Offset(12, 12), 2.6, _fill(color));
}

/// The five silhouettes of the puzzle pieces.
///
/// Each one has its knobs and sockets on different sides, so every piece looks
/// different and its spot on the picture can be drawn in the same shape.
enum JigsawShape { one, two, three, four, five }

/// Builds the outline of one jigsaw piece in a 64x64 box.
///
/// A `true` side has a knob sticking out, `false` has a socket cut in.
Path jigsawPath(JigsawShape shape) {
  switch (shape) {
    case JigsawShape.one:
      return _jigsaw(top: true, right: false, bottom: true, left: false);
    case JigsawShape.two:
      return _jigsaw(top: false, right: true, bottom: false, left: true);
    case JigsawShape.three:
      return _jigsaw(top: true, right: true, bottom: false, left: false);
    case JigsawShape.four:
      return _jigsaw(top: false, right: false, bottom: true, left: true);
    case JigsawShape.five:
      return _jigsaw(top: true, right: false, bottom: false, left: true);
  }
}

Path _jigsaw({
  required bool top,
  required bool right,
  required bool bottom,
  required bool left,
}) {
  const double knob = 7;
  const Radius round = Radius.circular(knob);
  final Path path = Path()..moveTo(12, 14);
  path.lineTo(25, 14);
  path.arcToPoint(
    const Offset(39, 14),
    radius: round,
    largeArc: true,
    clockwise: top,
  );
  path.lineTo(52, 14);
  path.lineTo(52, 27);
  path.arcToPoint(
    const Offset(52, 41),
    radius: round,
    largeArc: true,
    clockwise: right,
  );
  path.lineTo(52, 54);
  path.lineTo(39, 54);
  path.arcToPoint(
    const Offset(25, 54),
    radius: round,
    largeArc: true,
    clockwise: bottom,
  );
  path.lineTo(12, 54);
  path.lineTo(12, 41);
  path.arcToPoint(
    const Offset(12, 27),
    radius: round,
    largeArc: true,
    clockwise: !left,
  );
  path.close();
  return path;
}

/// The puzzle-piece silhouette used by the activities game.
///
/// A solid piece is drawn with [PuzzlePieceShape]; an empty spot on the picture
/// is the outline of the same shape, in the colour of the piece that fits it,
/// so a child can see which piece goes where.
class PuzzlePieceShape extends StatelessWidget {
  const PuzzlePieceShape({
    super.key,
    required this.color,
    this.shape = JigsawShape.one,
    this.strokeColor = const Color(0xFFFFFFFF),
    this.strokeWidth = 2.5,
    this.shadow = false,
    this.outline = false,
  });

  /// Only the edge of the piece, in [color].
  const PuzzlePieceShape.outline({
    super.key,
    required this.color,
    this.shape = JigsawShape.one,
    this.strokeWidth = 3.5,
  }) : strokeColor = const Color(0xB8FFFFFF),
       shadow = false,
       outline = true;

  final Color color;
  final JigsawShape shape;
  final Color strokeColor;
  final double strokeWidth;

  /// Draws a soft shadow under the piece, following its shape.
  final bool shadow;

  /// Draws the shape as an outline instead of a solid piece.
  final bool outline;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _PuzzlePainter(
        color,
        shape,
        strokeColor,
        strokeWidth,
        shadow,
        outline,
      ),
      size: Size.infinite,
    );
  }
}

class _PuzzlePainter extends CustomPainter {
  _PuzzlePainter(
    this.color,
    this.shape,
    this.strokeColor,
    this.strokeWidth,
    this.shadow,
    this.outline,
  );

  final Color color;
  final JigsawShape shape;
  final Color strokeColor;
  final double strokeWidth;
  final bool shadow;
  final bool outline;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = math.min(size.width / 64, size.height / 64);
    canvas.save();
    canvas.translate(
      (size.width - 64 * scale) / 2,
      (size.height - 64 * scale) / 2,
    );
    canvas.scale(scale, scale);
    final Path path = jigsawPath(shape);
    if (outline) {
      // A soft white edge first, so the coloured outline reads on the picture.
      canvas.drawPath(path, _stroke(strokeColor, strokeWidth + 3.5));
      canvas.drawPath(path, _stroke(color, strokeWidth));
      canvas.restore();
      return;
    }
    if (shadow) {
      canvas.save();
      canvas.translate(0, 4);
      canvas.drawPath(
        path,
        Paint()
          ..color = const Color(0x40000000)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
      );
      canvas.restore();
    }
    canvas.drawPath(path, _fill(color));
    canvas.drawPath(path, _stroke(strokeColor, strokeWidth));
    canvas.restore();
  }

  @override
  bool shouldRepaint(_PuzzlePainter old) =>
      old.color != color ||
      old.shape != shape ||
      old.strokeColor != strokeColor ||
      old.strokeWidth != strokeWidth ||
      old.shadow != shadow ||
      old.outline != outline;
}
