import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class FadeInWrapper extends StatelessWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;

  const FadeInWrapper({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 600),
  });

  @override
  Widget build(BuildContext context) {
    return child.animate().fade(duration: duration, delay: delay);
  }
}

class SlideUpWrapper extends StatelessWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  final double offset;

  const SlideUpWrapper({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 600),
    this.offset = 30.0,
  });

  @override
  Widget build(BuildContext context) {
    return child
        .animate()
        .fade(duration: duration, delay: delay)
        .slideY(begin: offset / 100, end: 0, duration: duration, delay: delay, curve: Curves.easeOutCubic);
  }
}

class HoverLiftWrapper extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;

  const HoverLiftWrapper({super.key, required this.child, this.onTap});

  @override
  State<HoverLiftWrapper> createState() => _HoverLiftWrapperState();
}

class _HoverLiftWrapperState extends State<HoverLiftWrapper> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          transform: Matrix4.translationValues(0, _isHovered ? -5 : 0, 0),
          child: widget.child,
        ),
      ),
    );
  }
}
