import 'dart:async';

import 'package:flutter/material.dart';

/// How long the splash stays at least, counted from the app's first frame.
const Duration kMinSplashDuration = Duration(seconds: 2);

/// The launch screen carried on inside the app, so that it can be held: the
/// phone's own splash goes with the first frame. [child] is built and at work
/// underneath from the start.
class SplashOverlay extends StatefulWidget {
  const SplashOverlay({super.key, required this.hold, required this.child});

  /// [Duration.zero] shows no splash at all.
  final Duration hold;
  final Widget child;

  static const String image = 'assets/branding/splash-android12.png';
  static const Color background = Color(0xFF0D1411);

  /// The size the phone's splash draws the picture at.
  static const double imageSize = 288;

  @override
  State<SplashOverlay> createState() => _SplashOverlayState();
}

class _SplashOverlayState extends State<SplashOverlay> {
  late bool _shown = widget.hold > Duration.zero;
  bool _fading = false;
  bool _started = false;
  Timer? _timer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_shown || _started) return;
    _started = true;
    // No frame until the picture is ready, so the name does not blink out
    // between the phone's splash and this one.
    final binding = WidgetsBinding.instance..deferFirstFrame();
    precacheImage(
      const AssetImage(SplashOverlay.image),
      context,
      onError: (_, _) {},
    ).whenComplete(() {
      binding.allowFirstFrame();
      if (!mounted) return;
      _timer = Timer(widget.hold, () => setState(() => _fading = true));
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Stack(
    textDirection: TextDirection.ltr,
    fit: StackFit.expand,
    children: [
      widget.child,
      if (_shown)
        AnimatedOpacity(
          key: const Key('splash'),
          opacity: _fading ? 0 : 1,
          duration: const Duration(milliseconds: 250),
          onEnd: () => setState(() => _shown = false),
          child: const ColoredBox(
            color: SplashOverlay.background,
            child: Center(
              child: Image(
                image: AssetImage(SplashOverlay.image),
                width: SplashOverlay.imageSize,
                height: SplashOverlay.imageSize,
                semanticLabel: 'Price Scout',
              ),
            ),
          ),
        ),
    ],
  );
}
