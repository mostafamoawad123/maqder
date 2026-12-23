import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../core/app_state.dart';
import '../core/assets.dart';
import '../core/routes.dart';
import '../core/theme.dart';
import '../data/content.dart';
import '../models/app_note.dart';
import '../widgets/app_icon.dart';
import '../widgets/app_screen.dart';
import '../widgets/primary_button.dart';
import '../widgets/top_bars.dart';

/// The puzzle game: drag the five pieces onto the spots of the house.
///
/// Only a drag can place a piece, and only onto its own spot. A piece dropped
/// anywhere else springs back to the tray.
class ActivitiesScreen extends StatefulWidget {
  const ActivitiesScreen({super.key});

  @override
  State<ActivitiesScreen> createState() => _ActivitiesScreenState();
}

class _ActivitiesScreenState extends State<ActivitiesScreen> {
  /// How far outside its spot a piece may be let go and still count.
  static const double _dropTolerance = 18;

  final List<String> _placed = <String>[];
  final Map<String, GlobalKey> _pieceKeys = <String, GlobalKey>{
    for (final ActivityPiece piece in activityPieces) piece.id: GlobalKey(),
  };
  final Map<String, GlobalKey> _slotKeys = <String, GlobalKey>{
    for (final ActivityPiece piece in activityPieces) piece.id: GlobalKey(),
  };
  String _hint = '';
  String? _dragging;
  Offset _dragOffset = Offset.zero;

  bool get _complete => _placed.length == activityPieces.length;

  void _startDrag(String id) {
    if (_placed.contains(id)) {
      return;
    }
    setState(() {
      _dragging = id;
      _dragOffset = Offset.zero;
    });
  }

  void _updateDrag(String id, Offset delta) {
    if (_dragging != id) {
      return;
    }
    setState(() {
      _dragOffset += delta;
    });
  }

  /// True when the piece is over its own spot, within [_dropTolerance].
  bool _isOverOwnSpot(String id) {
    final BuildContext? pieceContext = _pieceKeys[id]?.currentContext;
    final BuildContext? slotContext = _slotKeys[id]?.currentContext;
    if (pieceContext == null || slotContext == null) {
      return false;
    }
    final RenderBox? pieceBox = pieceContext.findRenderObject() as RenderBox?;
    final RenderBox? slotBox = slotContext.findRenderObject() as RenderBox?;
    if (pieceBox == null ||
        slotBox == null ||
        !pieceBox.hasSize ||
        !slotBox.hasSize) {
      return false;
    }
    final Rect spot = (slotBox.localToGlobal(Offset.zero) & slotBox.size)
        .inflate(_dropTolerance);
    final Offset center = pieceBox.localToGlobal(
      pieceBox.size.center(Offset.zero),
    );
    return spot.contains(center);
  }

  void _endDrag(String id) {
    if (_dragging != id) {
      return;
    }
    final bool accepted = _isOverOwnSpot(id);
    setState(() {
      _dragging = null;
      _dragOffset = Offset.zero;
    });
    if (accepted) {
      _place(id);
    }
  }

  void _cancelDrag(String id) {
    if (_dragging != id) {
      return;
    }
    setState(() {
      _dragging = null;
      _dragOffset = Offset.zero;
    });
  }

  void _place(String id) {
    if (_placed.contains(id)) {
      return;
    }
    setState(() {
      _placed.add(id);
      _hint = '';
      _dragging = null;
      _dragOffset = Offset.zero;
    });
    if (_placed.length == activityPieces.length) {
      AppScope.of(context).addNote(
        kind: AppNote.task,
        title: 'أكملت الصورة',
        body: 'الأنشطة والألعاب',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppState state = AppScope.of(context);

    return AppScreen(
      headerColor: AppColors.headerTop,
      header: AppTopBar(
        title: 'الأنشطة والألعاب',
        icon: AppIconName.puzzle,
        onBack: () => goBack(context, Routes.home),
      ),
      background: AppColors.activitiesScreen,
      body: Padding(
        padding: const EdgeInsets.fromLTRB(14, 16, 14, 18),
        child: Column(
          children: <Widget>[
            Expanded(
              child: Container(
                padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: <Widget>[
                    const SizedBox(height: 4),
                    Text(
                      'أكمل المهمة',
                      textAlign: TextAlign.center,
                      style: cairo(
                        size: 22,
                        weight: FontWeight.w900,
                        color: AppColors.activityTitle,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Flexible(
                      flex: 2,
                      child: _PuzzleFrame(
                        placed: _placed,
                        done: _complete,
                        slotKeys: _slotKeys,
                      ),
                    ),
                    if (_complete) ...<Widget>[
                      const SizedBox(height: 14),
                      Text(
                        'أكملت الصورة',
                        textAlign: TextAlign.center,
                        style: cairo(
                          size: 19,
                          weight: FontWeight.w900,
                          color: AppColors.success,
                        ),
                      ),
                    ] else ...<Widget>[
                      const Spacer(),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            for (final ActivityPiece piece in activityPieces)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                child: _DraggablePiece(
                                  piece: piece,
                                  placed: _placed.contains(piece.id),
                                  dragging: _dragging == piece.id,
                                  offset: _dragging == piece.id
                                      ? _dragOffset
                                      : Offset.zero,
                                  bodyKey: _pieceKeys[piece.id]!,
                                  onDragStart: () => _startDrag(piece.id),
                                  onDragUpdate: (Offset delta) =>
                                      _updateDrag(piece.id, delta),
                                  onDragEnd: () => _endDrag(piece.id),
                                  onDragCancel: () => _cancelDrag(piece.id),
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'اسحب القطعة لمكانها في البيت',
                        textAlign: TextAlign.center,
                        style: cairo(
                          size: 15,
                          weight: FontWeight.w700,
                          color: AppColors.activityHint,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            if (_hint.isNotEmpty) ...<Widget>[
              const SizedBox(height: 13),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: AppColors.warnBackground,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _hint,
                  style: cairo(
                    size: 13,
                    weight: FontWeight.w700,
                    height: 20 / 13,
                    color: AppColors.warnInk,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 13),
            PrimaryButton(
              label: 'تحقق',
              chevron: true,
              height: 54,
              radius: 18,
              fontSize: 19,
              onTap: () {
                if (_complete) {
                  state.finishActivities();
                  openRoute(context, Routes.congrats);
                } else {
                  setState(() {
                    _hint = 'لسه فاضل قطع من البازل. اسحب كل قطعة على مكانها في البيت.';
                  });
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// The picture with the five empty spots and the grid over it.
class _PuzzleFrame extends StatelessWidget {
  const _PuzzleFrame({
    required this.placed,
    required this.done,
    required this.slotKeys,
  });

  final List<String> placed;
  final bool done;
  final Map<String, GlobalKey> slotKeys;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 314 / 269,
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final double w = constraints.maxWidth;
          final double h = constraints.maxHeight;
          return Container(
            decoration: BoxDecoration(
              gradient: AppGradients.activityFrame,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.frameBorder, width: 2),
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              children: <Widget>[
                Positioned.fill(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(8, 12, 8, 4),
                    child: Image.asset(AppAssets.house, fit: BoxFit.contain),
                  ),
                ),
                for (final ActivityPiece piece in activityPieces)
                  if (activitySlots[piece.id] != null)
                    Positioned(
                      left: activitySlots[piece.id]![0] * w,
                      top: activitySlots[piece.id]![1] * h,
                      width: activitySlots[piece.id]![2] * w,
                      height: activitySlots[piece.id]![2] * w,
                      child: _Slot(
                        key: slotKeys[piece.id],
                        color: piece.color,
                        shape: piece.shape,
                        filled: placed.contains(piece.id),
                      ),
                    ),
                Positioned.fill(
                  child: IgnorePointer(
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 450),
                      opacity: done ? 0 : 1,
                      child: const CustomPaint(painter: _GridPainter()),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _Slot extends StatelessWidget {
  const _Slot({
    super.key,
    required this.color,
    required this.shape,
    required this.filled,
  });

  final Color color;
  final JigsawShape shape;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    // The empty spot is the outline of the piece that belongs there, in that
    // piece's own shape and colour, so a child can see which piece goes where.
    return filled
        ? PuzzlePieceShape(color: color, shape: shape)
        : PuzzlePieceShape.outline(color: color, shape: shape);
  }
}

/// A piece in the tray. It only moves while it is being dragged.
class _DraggablePiece extends StatelessWidget {
  const _DraggablePiece({
    required this.piece,
    required this.placed,
    required this.dragging,
    required this.offset,
    required this.bodyKey,
    required this.onDragStart,
    required this.onDragUpdate,
    required this.onDragEnd,
    required this.onDragCancel,
  });

  final ActivityPiece piece;
  final bool placed;
  final bool dragging;
  final Offset offset;
  final GlobalKey bodyKey;
  final VoidCallback onDragStart;
  final ValueChanged<Offset> onDragUpdate;
  final VoidCallback onDragEnd;
  final VoidCallback onDragCancel;

  @override
  Widget build(BuildContext context) {
    if (placed) {
      return const SizedBox(width: 76, height: 76);
    }
    return TweenAnimationBuilder<Offset>(
      tween: Tween<Offset>(begin: Offset.zero, end: offset),
      duration: dragging ? Duration.zero : const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      builder: (BuildContext context, Offset value, Widget? child) {
        return Transform.translate(offset: value, child: child);
      },
      child: GestureDetector(
        onPanStart: (DragStartDetails details) => onDragStart(),
        onPanUpdate: (DragUpdateDetails details) => onDragUpdate(details.delta),
        onPanEnd: (DragEndDetails details) => onDragEnd(),
        onPanCancel: onDragCancel,
        child: SizedBox(
          key: bodyKey,
          width: 76,
          height: 76,
          child: PuzzlePieceShape(
            color: piece.color,
            shape: piece.shape,
            shadow: true,
          ),
        ),
      ),
    );
  }
}

/// The faint white grid drawn over the picture.
class _GridPainter extends CustomPainter {
  const _GridPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = const Color(0x8CFFFFFF)
      ..strokeWidth = 2;
    final double stepX = size.width / 4;
    final double stepY = size.height / 3;
    for (int i = 1; i < 4; i++) {
      final double x = stepX * i;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (int i = 1; i < 3; i++) {
      final double y = math.min(stepY * i, size.height);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_GridPainter oldDelegate) => false;
}
