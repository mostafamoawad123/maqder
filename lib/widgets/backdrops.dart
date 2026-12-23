import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../core/theme.dart';
import 'app_icon.dart';

/// The soft pastel backdrop of the launch screen.
class LaunchBackdrop extends StatelessWidget {
  const LaunchBackdrop({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox.expand(
      child: CustomPaint(painter: _LaunchBackdropPainter()),
    );
  }
}

class _LaunchBackdropPainter extends CustomPainter {
  const _LaunchBackdropPainter();

  static const double _boxWidth = 886;
  static const double _boxHeight = 2077;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = AppColors.launchBackground,
    );

    final double scale = math.max(
      size.width / _boxWidth,
      size.height / _boxHeight,
    );
    canvas.save();
    canvas.translate(
      (size.width - _boxWidth * scale) / 2,
      (size.height - _boxHeight * scale) / 2,
    );
    canvas.scale(scale);

    // Soft clouds behind the boy.
    final Paint cloud = Paint()
      ..color = const Color(0xE6EAF2FF)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, 30);
    const List<List<double>> clouds = <List<double>>[
      <double>[40, 1000, 120, 96],
      <double>[50, 1170, 96, 76],
      <double>[855, 920, 112, 90],
      <double>[860, 1100, 96, 78],
      <double>[120, 1620, 130, 86],
      <double>[790, 1600, 130, 86],
    ];
    for (final List<double> cloudShape in clouds) {
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(cloudShape[0], cloudShape[1]),
          width: cloudShape[2] * 2,
          height: cloudShape[3] * 2,
        ),
        cloud,
      );
    }

    _block(
      canvas,
      angle: 12,
      pivot: const Offset(40, 90),
      rect: const Rect.fromLTWH(-40, 30, 120, 110),
      color: const Color(0xFF4A9BF0),
      circles: const <List<double>>[
        <double>[40, 30, 26],
        <double>[0, 86, 24],
      ],
    );
    _block(
      canvas,
      angle: -10,
      pivot: const Offset(30, 250),
      rect: const Rect.fromLTWH(-30, 200, 100, 96),
      color: const Color(0xFFF5B31E),
      circles: const <List<double>>[
        <double>[20, 200, 22],
      ],
    );
    _block(
      canvas,
      angle: -12,
      pivot: const Offset(850, 80),
      rect: const Rect.fromLTWH(800, 20, 120, 110),
      color: const Color(0xFFEF6F9B),
      circles: const <List<double>>[
        <double>[860, 20, 26],
        <double>[920, 76, 24],
      ],
    );
    _block(
      canvas,
      angle: 10,
      pivot: const Offset(880, 250),
      rect: const Rect.fromLTWH(830, 200, 100, 96),
      color: const Color(0xFFF5B31E),
      circles: const <List<double>>[
        <double>[880, 200, 22],
      ],
    );

    canvas.restore();
  }

  void _block(
    Canvas canvas, {
    required double angle,
    required Offset pivot,
    required Rect rect,
    required Color color,
    required List<List<double>> circles,
  }) {
    canvas.save();
    canvas.translate(pivot.dx, pivot.dy);
    canvas.rotate(angle * math.pi / 180);
    canvas.translate(-pivot.dx, -pivot.dy);
    final Paint paint = Paint()..color = color;
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(16)),
      paint,
    );
    for (final List<double> circle in circles) {
      canvas.drawCircle(Offset(circle[0], circle[1]), circle[2], paint);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_LaunchBackdropPainter oldDelegate) => false;
}

/// The blue backdrop with confetti behind the congratulations card.
class CongratsBackdrop extends StatelessWidget {
  const CongratsBackdrop({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox.expand(
      child: DecoratedBox(
        decoration: BoxDecoration(gradient: AppGradients.congratsBackdrop),
        child: CustomPaint(painter: _CongratsBackdropPainter()),
      ),
    );
  }
}

class _CongratsBackdropPainter extends CustomPainter {
  const _CongratsBackdropPainter();

  static const double _boxWidth = 390;
  static const double _boxHeight = 844;

  static const List<List<double>> _clouds = <List<double>>[
    <double>[34, 792, 96, 60],
    <double>[356, 806, 104, 64],
    <double>[18, 600, 52, 40],
    <double>[376, 520, 54, 42],
    <double>[120, 120, 70, 42],
    <double>[286, 92, 62, 38],
  ];

  static const List<_Confetti> _confetti = <_Confetti>[
    _Confetti(173, 25, 15, 4, 2, Color(0xFF2F7FE0), -51, 180.5, 27),
    _Confetti(282, 18, 14, 4, 2, Color(0xFF38B98A), 56, 289, 20),
    _Confetti(117, 10, 10, 7, 3.5, Color(0xFF4A9BF0), -7, 122, 13.5),
    _Confetti(131, 17, 17, 7, 3.5, Color(0xFF2F7FE0), -53, 139.5, 20.5),
    _Confetti(297, 21, 12, 4, 2, Color(0xFF38B98A), 13, 303, 23),
    _Confetti(211, 12, 12, 4, 2, Color(0xFF2F7FE0), 11, 217, 14),
    _Confetti(76, 43, 15, 5, 2.5, Color(0xFF4A9BF0), 9, 83.5, 45.5),
    _Confetti(300, 45, 17, 5, 2.5, Color(0xFF38B98A), -47, 308.5, 47.5),
    _Confetti(300, 87, 12, 6, 3, Color(0xFF38B98A), -48, 306, 90),
    _Confetti(40, 78, 9, 5, 2.5, Color(0xFFF58A3C), 3, 44.5, 80.5),
    _Confetti(280, 60, 14, 7, 3.5, Color(0xFF7C4DD8), 14, 287, 63.5),
    _Confetti(193, 44, 12, 5, 2.5, Color(0xFF2F7FE0), 29, 199, 46.5),
    _Confetti(132, 16, 13, 7, 3.5, Color(0xFFEF6F9B), 52, 138.5, 19.5),
    _Confetti(237, 42, 10, 4, 2, Color(0xFF7C4DD8), 5, 242, 44),
    _Confetti(364, 227, 16, 7, 3.5, Color(0xFFF58A3C), -55, 372, 230.5),
    _Confetti(364, 324, 14, 7, 3.5, Color(0xFF2F7FE0), 14, 371, 327.5),
    _Confetti(33, 288, 16, 4, 2, Color(0xFFF58A3C), -53, 41, 290),
    _Confetti(335, 295, 15, 6, 3, Color(0xFF7C4DD8), -58, 342.5, 298),
    _Confetti(26, 402, 9, 5, 2.5, Color(0xFFEF6F9B), 38, 30.5, 404.5),
    _Confetti(12, 353, 15, 7, 3.5, Color(0xFFF5B31E), -50, 19.5, 356.5),
    _Confetti(341, 220, 15, 6, 3, Color(0xFF7C4DD8), 30, 348.5, 223),
    _Confetti(191, 774, 15, 5, 2.5, Color(0xFF4A9BF0), -41, 198.5, 776.5),
    _Confetti(98, 638, 12, 5, 2.5, Color(0xFF7C4DD8), -59, 104, 640.5),
    _Confetti(309, 646, 13, 6, 3, Color(0xFF38B98A), 47, 315.5, 649),
    _Confetti(58, 690, 14, 6, 3, Color(0xFFF58A3C), 21, 65, 693),
    _Confetti(262, 700, 11, 5, 2.5, Color(0xFF2F7FE0), -33, 267.5, 702.5),
    _Confetti(158, 660, 13, 6, 3, Color(0xFFEF6F9B), 62, 164.5, 663),
    _Confetti(330, 560, 12, 5, 2.5, Color(0xFFF5B31E), -22, 336, 562.5),
    _Confetti(44, 500, 13, 6, 3, Color(0xFF38B98A), 44, 50.5, 503),
    _Confetti(210, 528, 14, 5, 2.5, Color(0xFF4A9BF0), -66, 217, 530.5),
    _Confetti(126, 470, 11, 5, 2.5, Color(0xFF7C4DD8), 18, 131.5, 472.5),
    _Confetti(268, 452, 12, 6, 3, Color(0xFFEF6F9B), -39, 274, 455),
    _Confetti(80, 300, 12, 5, 2.5, Color(0xFF2F7FE0), 55, 86, 302.5),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final double scale = math.max(
      size.width / _boxWidth,
      size.height / _boxHeight,
    );
    canvas.save();
    canvas.translate(
      (size.width - _boxWidth * scale) / 2,
      (size.height - _boxHeight * scale) / 2,
    );
    canvas.scale(scale);

    final Paint cloud = Paint()..color = const Color(0xB8FFFFFF);
    for (final List<double> shape in _clouds) {
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(shape[0], shape[1]),
          width: shape[2] * 2,
          height: shape[3] * 2,
        ),
        cloud,
      );
    }

    for (final _Confetti piece in _confetti) {
      final Paint paint = Paint()..color = piece.color;
      canvas.save();
      canvas.translate(piece.pivotX, piece.pivotY);
      canvas.rotate(piece.angle * math.pi / 180);
      canvas.translate(-piece.pivotX, -piece.pivotY);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(piece.x, piece.y, piece.width, piece.height),
          Radius.circular(piece.radius),
        ),
        paint,
      );
      canvas.restore();
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(_CongratsBackdropPainter oldDelegate) => false;
}

/// The green hill with the four puzzle pieces, used by the about screen.
class AboutHill extends StatelessWidget {
  const AboutHill({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 92,
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final double width = constraints.maxWidth;
          return Stack(
            alignment: Alignment.bottomCenter,
            children: <Widget>[
              Positioned(
                bottom: 0,
                left: -width * 0.06,
                right: -width * 0.06,
                child: Container(
                  height: 104,
                  decoration: BoxDecoration(
                    gradient: AppGradients.hill,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.elliptical(width * 0.56, 64),
                      topRight: Radius.elliptical(width * 0.56, 64),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    for (final Color color in const <Color>[
                      Color(0xFF4FC3F7),
                      Color(0xFFF5A623),
                      Color(0xFF43B97F),
                      Color(0xFFE85C7A),
                    ])
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: SizedBox(
                          width: 66,
                          height: 66,
                          child: PuzzlePieceShape(
                            color: color,
                            strokeColor: Colors.transparent,
                            strokeWidth: 0,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// One piece of confetti on the congratulations backdrop.
class _Confetti {
  const _Confetti(
    this.x,
    this.y,
    this.width,
    this.height,
    this.radius,
    this.color,
    this.angle,
    this.pivotX,
    this.pivotY,
  );

  final double x;
  final double y;
  final double width;
  final double height;
  final double radius;
  final Color color;
  final double angle;
  final double pivotX;
  final double pivotY;
}
