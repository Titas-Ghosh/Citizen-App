import 'package:flutter/material.dart';

class StaggeredEnterAnim extends StatefulWidget {
  final Widget child;
  final int delay; // milliseconds delay before starting
  final double slideOffset;

  const StaggeredEnterAnim({
    super.key,
    required this.child,
    required this.delay,
    this.slideOffset = 50.0,
  });

  @override
  State<StaggeredEnterAnim> createState() => _StaggeredEnterAnimState();
}

class _StaggeredEnterAnimState extends State<StaggeredEnterAnim> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacity;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200), // Longer duration for the spring to settle
    );

    _opacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.5, curve: Curves.easeOut)),
    );

    _slide = Tween<Offset>(begin: Offset(0, widget.slideOffset), end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );

    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: _opacity.value,
          child: Transform.translate(
            offset: _slide.value,
            child: widget.child,
          ),
        );
      },
    );
  }
}
