import 'dart:async';
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import '../core/app_state.dart';
import '../core/assets.dart';
import '../core/photo_picker.dart';
import '../core/routes.dart';
import '../core/theme.dart';
import '../data/content.dart';
import '../models/app_note.dart';
import '../widgets/app_icon.dart';
import '../widgets/app_screen.dart';
import '../widgets/cards.dart';
import '../widgets/avatar.dart';
import '../widgets/top_bars.dart';

/// The profile photo screen: the picture large, the name under it, and a
/// pencil that opens the phone's photo picker. Tapping the picture shows it
/// bigger; closing that view comes back here.
class PhotoScreen extends StatefulWidget {
  const PhotoScreen({super.key, this.pickPhoto});

  /// Lets a test supply its own picker; the app uses the phone's.
  final Future<Uint8List?> Function()? pickPhoto;

  @override
  State<PhotoScreen> createState() => _PhotoScreenState();
}

class _PhotoScreenState extends State<PhotoScreen> {
  String _message = '';
  bool _picking = false;

  Future<void> _pick() async {
    if (_picking) {
      return;
    }
    setState(() {
      _picking = true;
      _message = '';
    });
    final AppState state = AppScope.of(context);
    try {
      final Uint8List? bytes = await (widget.pickPhoto ?? pickProfilePhoto)();
      if (!mounted) {
        return;
      }
      if (bytes == null) {
        setState(() {
          _picking = false;
        });
        return;
      }
      state.setAvatar(bytes);
      state.addNote(
        kind: AppNote.account,
        title: 'تحديث الصورة الشخصية',
        body: 'صورتك الجديدة بانت في الرئيسية وملفك الشخصي',
      );
      setState(() {
        _picking = false;
        _message = 'صورتك الشخصية اتغيرت.';
      });
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _picking = false;
        _message = 'مش عارفين نقرا الصورة دي. جرب صورة تانية.';
      });
    }
  }

  void _openViewer(Uint8List? photo) {
    Navigator.of(context).push<void>(
      PageRouteBuilder<void>(
        opaque: false,
        barrierColor: null,
        transitionDuration: const Duration(milliseconds: 180),
        reverseTransitionDuration: const Duration(milliseconds: 180),
        pageBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
            ) {
              return _PhotoViewer(photo: photo);
            },
        transitionsBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
              Widget child,
            ) {
              return FadeTransition(opacity: animation, child: child);
            },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppState state = AppScope.of(context);
    final Level level = levelFor(state.progress.points);
    final int percent = ((state.progress.points / 600) * 100).round().clamp(
      0,
      100,
    );

    return AppScreen(
      headerColor: AppColors.headerTop,
      header: AppTopBar(
        title: 'تغيير الصورة الشخصية',
        icon: AppIconName.user,
        onBack: () => goBack(context, Routes.settings),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(14, 22, 14, 20),
        child: Column(
          children: <Widget>[
            // The picture, with the pencil sitting on it as an edit badge.
            SizedBox(
              width: 200,
              height: 200,
              child: Stack(
                clipBehavior: Clip.none,
                children: <Widget>[
                  Positioned.fill(
                    child: GestureDetector(
                      key: const ValueKey<String>('photo-picture'),
                      onTap: () => _openViewer(state.avatarBytes),
                      child: Avatar(
                        size: 200,
                        photo: state.avatarBytes,
                        background: AppColors.avatarBackground,
                      ),
                    ),
                  ),
                  Positioned(
                    right: 8,
                    bottom: 8,
                    child: GestureDetector(
                      key: const ValueKey<String>('photo-pencil'),
                      onTap: _pick,
                      child: Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: AppColors.blueSoft,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.white, width: 3),
                        ),
                        child: Center(
                          child: AppIcon(
                            AppIconName.pen,
                            height: 19,
                            color: AppColors.blue,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              state.progress.displayName,
              textAlign: TextAlign.center,
              style: cairo(size: 20, weight: FontWeight.w900),
            ),
            if (_message.isNotEmpty) ...<Widget>[
              const SizedBox(height: 10),
              Text(
                _message,
                textAlign: TextAlign.center,
                style: cairo(
                  size: 12.5,
                  weight: FontWeight.w700,
                  height: 20 / 12.5,
                  color: _message.startsWith('صورتك')
                      ? AppColors.success
                      : AppColors.warnInk,
                ),
              ),
            ],
            // Everything the profile page shows, kept exactly as it was.
            if (state.progress.email.isNotEmpty) ...<Widget>[
              const SizedBox(height: 4),
              Text(
                state.progress.email,
                textAlign: TextAlign.center,
                textDirection: TextDirection.ltr,
                style: cairo(
                  size: 13,
                  weight: FontWeight.w600,
                  color: AppColors.profileEmail,
                ),
              ),
            ],
            const SizedBox(height: 9),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
              decoration: BoxDecoration(
                color: AppColors.levelPillBackground,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                'المستوى الحالي\n${level.name}',
                textAlign: TextAlign.center,
                style: cairo(
                  size: 13.5,
                  weight: FontWeight.w800,
                  height: 1.45,
                  color: AppColors.levelPillInk,
                ),
              ),
            ),
            const SizedBox(height: 16),
            AppCard(
              radius: 22,
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
              child: Column(
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      const AppIcon(
                        AppIconName.star,
                        height: 26,
                        color: AppColors.starBig,
                      ),
                      const SizedBox(width: 9),
                      Text(
                        'نقاطك',
                        style: cairo(size: 16, weight: FontWeight.w900),
                      ),
                      const Spacer(),
                      Text(
                        '${state.progress.points}',
                        style: cairo(
                          size: 20,
                          weight: FontWeight.w900,
                          color: AppColors.pointsValue,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: Container(
                      height: 12,
                      color: AppColors.progressTrack,
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: percent / 100,
                        child: Container(
                          decoration: const BoxDecoration(
                            gradient: AppGradients.progress,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            AppCard(
              child: Column(
                children: <Widget>[
                  CardPill(text: 'إنجازاتك'),
                  const SizedBox(height: 10),
                  Row(
                    children: <Widget>[
                      for (final BadgeInfo badge in badges)
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 5),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.blueSoft,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Opacity(
                              opacity: badge.unlocked ? 1 : 0.45,
                              child: Image.asset(
                                badge.art == 'gold'
                                    ? 'assets/images/badge-gold.png'
                                    : badge.art == 'blue'
                                    ? 'assets/images/badge-blue.png'
                                    : 'assets/images/badge-purple.png',
                                width: 60,
                                height: 60,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The picture shown full screen, with a close button.
class _PhotoViewer extends StatefulWidget {
  const _PhotoViewer({required this.photo});

  final Uint8List? photo;

  @override
  State<_PhotoViewer> createState() => _PhotoViewerState();
}

class _PhotoViewerState extends State<_PhotoViewer> {
  late final ImageProvider<Object> _image = widget.photo != null
      ? MemoryImage(widget.photo!)
      : const AssetImage(AppAssets.avatarBoy);

  /// Width divided by height of the picture, so the frame hugs it exactly.
  double _aspect = 1;

  @override
  void initState() {
    super.initState();
    _readAspect();
  }

  Future<void> _readAspect() async {
    final ImageStream stream = _image.resolve(ImageConfiguration.empty);
    final Completer<double> done = Completer<double>();
    late final ImageStreamListener listener;
    listener = ImageStreamListener(
      (ImageInfo info, bool synchronousCall) {
        if (!done.isCompleted) {
          done.complete(info.image.width / info.image.height);
        }
        stream.removeListener(listener);
      },
      onError: (Object error, StackTrace? stackTrace) {
        if (!done.isCompleted) {
          done.complete(1);
        }
        stream.removeListener(listener);
      },
    );
    stream.addListener(listener);
    final double aspect = await done.future;
    if (!mounted) {
      return;
    }
    setState(() {
      _aspect = aspect;
    });
  }

  @override
  Widget build(BuildContext context) {
    final EdgeInsets insets = MediaQuery.paddingOf(context);
    return GestureDetector(
      key: const ValueKey<String>('photo-viewer'),
      behavior: HitTestBehavior.opaque,
      onTap: () => Navigator.of(context).pop(),
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          // 1. The dark backdrop, behind everything.
          const Positioned.fill(child: ColoredBox(color: Color(0xFA000000))),
          // 2. The picture, above the backdrop and at full brightness, as big
          // as fits with a margin. The frame hugs it and carries the same light
          // background the picture has in the app, so transparent edges do not
          // turn black against the dark backdrop.
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Center(
                child: AspectRatio(
                  aspectRatio: _aspect,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.avatarBackground,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: Image(
                        image: _image,
                        fit: BoxFit.contain,
                        width: double.infinity,
                        height: double.infinity,
                        filterQuality: FilterQuality.medium,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          // 3. The close button, on top of the picture.
          Positioned(
            top: insets.top + 8,
            left: 12,
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  color: Color(0x33FFFFFF),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CustomPaint(painter: _ClosePainter()),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A simple X, drawn so it needs no font.
class _ClosePainter extends CustomPainter {
  const _ClosePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = AppColors.white
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;
    canvas.drawLine(Offset.zero, Offset(size.width, size.height), paint);
    canvas.drawLine(Offset(size.width, 0), Offset(0, size.height), paint);
  }

  @override
  bool shouldRepaint(_ClosePainter oldDelegate) => false;
}
