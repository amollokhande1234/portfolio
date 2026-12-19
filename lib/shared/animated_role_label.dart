// Flutter's bundled Material library is used to avoid an extra dependency.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'dart:async';

class AnimatedRoleLabel extends StatefulWidget {
  const AnimatedRoleLabel({super.key});

  @override
  State<AnimatedRoleLabel> createState() => _AnimatedRoleLabelState();
}

class _AnimatedRoleLabelState extends State<AnimatedRoleLabel> {
  static const words = [
    'Software Developer',
    'Backend',
    'Flutter',
    'Mobile',
    'AR/VR',
    'Windows',
  ];
  Timer? timer;
  int index = 0;
  bool? reducedMotion;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduced = MediaQuery.disableAnimationsOf(context);
    if (reducedMotion == reduced) return;
    reducedMotion = reduced;
    timer?.cancel();
    index = 0;
    if (!reduced) {
      timer = Timer(const Duration(seconds: 1), advance);
    }
  }

  void advance() {
    if (!mounted || reducedMotion == true) return;
    setState(() => index = index == 3 ? 1 : index + 1);
    timer = Timer(const Duration(seconds: 2), advance);
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = DefaultTextStyle.of(context).style;
    double width = 0;
    for (final word in words) {
      final painter = TextPainter(
        text: TextSpan(text: word, style: style),
        textDirection: Directionality.of(context),
        textScaler: MediaQuery.textScalerOf(context),
      )..layout();
      if (painter.width > width) width = painter.width;
      painter.dispose();
    }
    return Semantics(
      label: 'Software Developer',
      excludeSemantics: true,
      child: SizedBox(
        width: width.ceilToDouble(),
        child: AnimatedSwitcher(
          duration: reducedMotion == true
              ? Duration.zero
              : const Duration(milliseconds: 350),
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, .12),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
          ),
          layoutBuilder: (current, previous) => Stack(
            alignment: Alignment.centerLeft,
            children: [...previous, ?current],
          ),
          child: Text(words[index], key: ValueKey(index), maxLines: 1),
        ),
      ),
    );
  }
}
